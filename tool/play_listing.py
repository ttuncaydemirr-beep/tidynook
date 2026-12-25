"""Updates the short and full description on Google Play from store/listing-1.3.0.json.

Titles, images, releases and every other store field stay untouched. The texts that were live before are
written to eski-magaza-metni.json (kept as a workflow artifact) so they can be restored.
  python3 tool/play_listing.py          # show the differences only
  python3 tool/play_listing.py apply    # write and send to review
"""
import json
import sys

from play_upload import PACKAGE, service

new = json.load(open("store/listing-1.3.0.json", encoding="utf-8"))["locales"]
for lang, t in new.items():
    if len(t["short_description"]) > 80 or len(t["full_description"]) > 4000:
        sys.exit(f"{lang}: too long")
edits = service().edits()
eid = edits.insert(packageName=PACKAGE, body={}).execute()["id"]
done = False
try:
    old = {x["language"]: x for x in edits.listings().list(packageName=PACKAGE, editId=eid).execute().get("listings", [])}
    json.dump(old, open("eski-magaza-metni.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("Live languages:", sorted(old))
    if set(new) - set(old):
        sys.exit(f"missing on Play: {sorted(set(new) - set(old))}")
    for lang, t in new.items():
        o = old[lang]
        print(lang, "| title:", o["title"], "| title same as file:", o["title"] == t["title"],
              "| short same:", o.get("shortDescription") == t["short_description"],
              "| full same:", o.get("fullDescription") == t["full_description"])
        edits.listings().patch(packageName=PACKAGE, editId=eid, language=lang, body={
            "language": lang, "shortDescription": t["short_description"], "fullDescription": t["full_description"]}).execute()
    if sys.argv[1:] == ["apply"]:
        edits.commit(packageName=PACKAGE, editId=eid).execute()
        done = True
        print("LISTING UPDATE OK")
    else:
        edits.validate(packageName=PACKAGE, editId=eid).execute()
        print("DRY RUN OK")
finally:
    if not done:
        edits.delete(packageName=PACKAGE, editId=eid).execute()
