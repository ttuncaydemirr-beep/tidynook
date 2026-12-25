"""Phone screenshots on Google Play from store/screenshots-1.3.3/<language>/1..7.png.

  python3 tool/play_screenshots.py backup   # downloads the live images to eski-gorseller/, changes nothing
  python3 tool/play_screenshots.py apply    # replaces the phone screenshots in one edit and sends it to review
Texts, icon, feature graphic, tablet images and releases stay untouched.
"""
import glob
import json
import os
import struct
import sys
import urllib.request

from googleapiclient.http import MediaFileUpload

from play_upload import PACKAGE, service

LANGS = ["tr-TR", "en-US", "de-DE", "ar"]
KIND = "phoneScreenshots"
DIR = "store/screenshots-1.3.3"
OLD = "eski-gorseller"
mode = sys.argv[1]
files = {l: sorted(glob.glob(f"{DIR}/{l}/*.png")) for l in LANGS}
for l, fs in files.items():
    assert len(fs) == 7, (l, len(fs))
    for f in fs:
        head = open(f, "rb").read(26)
        assert struct.unpack(">II", head[16:24]) == (1080, 1920) and head[25] == 2, f  # 24-bit, no alpha
edits = service().edits()
eid = edits.insert(packageName=PACKAGE, body={}).execute()["id"]
done = False
try:
    img = edits.images()
    kw = lambda l, k=KIND: dict(packageName=PACKAGE, editId=eid, language=l, imageType=k)
    live = {l: img.list(**kw(l)).execute().get("images", []) for l in LANGS}
    print("Live phone screenshots:", {l: len(v) for l, v in live.items()})
    if mode == "backup":
        for l, v in live.items():
            os.makedirs(f"{OLD}/{l}", exist_ok=True)
            for i, x in enumerate(v, 1):
                for u in (x["url"] + "=s0", x["url"]):
                    try:
                        d = urllib.request.urlopen(u, timeout=60).read()
                        break
                    except Exception as e:
                        d = b""
                if len(d) < 5000:
                    sys.exit(f"backup failed: {l} {i}")
                size = struct.unpack(">II", d[16:24]) if d[:4] == b"\x89PNG" else "jpg/webp"
                print(l, i, len(d), size)
                open(f"{OLD}/{l}/{i}.{'png' if d[:4] == bytes([137, 80, 78, 71]) else 'jpg'}", "wb").write(d)
        for k in ("sevenInchScreenshots", "tenInchScreenshots", "featureGraphic"):
            print(k, {l: len(img.list(**kw(l, k)).execute().get("images", [])) for l in LANGS})
        json.dump(live, open(f"{OLD}/liste.json", "w"), indent=1)
        print("BACKUP OK")
    elif mode == "apply":
        for l in LANGS:
            have = len(glob.glob(f"{OLD}/{l}/*.*"))
            if have != len(live[l]):
                sys.exit(f"no full backup for {l}: {have}/{len(live[l])}")
        for l in LANGS:
            img.deleteall(**kw(l)).execute()
            for f in files[l]:
                img.upload(**kw(l), media_body=MediaFileUpload(f, mimetype="image/png")).execute()
            n = len(img.list(**kw(l)).execute().get("images", []))
            print(l, "uploaded", n)
            assert n == 7
        edits.commit(packageName=PACKAGE, editId=eid).execute()
        done = True
        print("SCREENSHOTS UPDATE OK")
finally:
    if not done:
        edits.delete(packageName=PACKAGE, editId=eid).execute()
