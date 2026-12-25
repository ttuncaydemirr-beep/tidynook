import json,subprocess,time,re,os
from playwright.sync_api import sync_playwright
W='/home/claude/tmp/tidyweb/w'
def yerel(r):
    m=re.search(r'flutter-canvaskit/[^/]+/(.*)$',r.request.url.split('?')[0]);f=W+'/canvaskit/'+m[1] if m else ''
    if os.path.exists(f) and f: r.fulfill(path=f,headers={'access-control-allow-origin':'*','content-type':'application/wasm' if f.endswith('wasm') else 'text/javascript'})
    else: r.abort()
def kayit(lang,**k):
    d={"v":5,"lang":lang,"level":44,"done":list(range(44)),"sound":True,"styles":{"3":1,"7":2,"12":1},"extraStyles":list(range(45)),"bonusDone":10,"reminderAsked":True,"reviewAsked":True,"mechanicTipSeen":True,"daily":{"last":"2026-10-09","streak":12,"total":25,"days":["2026-10-08","2026-10-09"]}};d.update(k);return d
class Oyun:
    def __init__(s,port=8781,w=412,h=732,dsf=2):
        s.sv=subprocess.Popen(['python3','-m','http.server',str(port)],cwd=W,stdout=-3,stderr=-3);time.sleep(1)
        s.p=sync_playwright().start();s.b=s.p.chromium.launch(args=['--use-gl=swiftshader','--enable-unsafe-swiftshader']);s.o=dict(viewport={'width':w,'height':h},device_scale_factor=dsf,color_scheme='light');s.port=port
    def ac(s,k,tarih='2026-10-10'):
        if getattr(s,'c',0): s.c.close()
        s.c=s.b.new_context(**s.o,locale=k['lang']);g=s.c.new_page();g.route('**://*.gstatic.com/**',yerel)
        g.add_init_script("if(!localStorage.getItem('flutter.tidynook-v1'))localStorage.setItem('flutter.tidynook-v1',"+json.dumps(json.dumps(json.dumps(k)))+")")
        g.goto(f'http://localhost:{s.port}/?date={tarih}')
        g.wait_for_selector('flutter-view,flt-glass-pane',state='attached',timeout=30000);g.wait_for_timeout(4500);s.g=g;return g
    def kapat(s): s.b.close();s.p.stop();s.sv.kill()
import io,random
import numpy as np
from PIL import Image
TOHUM="(()=>{let a=%d;Math.random=()=>{a=(a+0x6D2B79F5)|0;let t=Math.imul(a^a>>>15,1|a);t=t+Math.imul(t^t>>>7,61|t)^t;return((t^t>>>14)>>>0)/4294967296}})()"
def im(g): return np.asarray(Image.open(io.BytesIO(g.screenshot())).convert('RGB')).astype(int)
def rug(a):
    m=(abs(a-np.array([0xCD,0xBB,0x9F])).sum(2)<12);k=a.shape[1]/412
    c=np.where(m.sum(0)>60)[0];r=np.where(m.sum(1)>60*k)[0];return c[0]/k,c[-1]/k,r[0]/k,r[-1]/k
class Tahta:
    def __init__(s,g):
        s.g=g;a=im(g);x0,x1,y0,y1=rug(a);s.k=a.shape[1]/412;s.s=(x1-x0+1)/332;s.x0=x0;s.y1=y1;s.y0=y1-262*s.s
    def p(s,x,y): return s.x0+(x-14)*s.s, s.y1-(626-y)*s.s
    def bir(s,a,b):
        ax,ay=s.p(*a);bx,by=s.p(*b);m=s.g.mouse;m.move(ax,ay);m.down();m.move((ax+bx)/2,(ay+by)/2);m.move(bx,by);m.move(bx,by);m.up();s.g.wait_for_timeout(480)
    def parca(s,a):
        i=im(s.g);x,y=s.p(*a);k=s.k;r=22;return i[int((y-r)*k):int((y+r)*k),int((x-r)*k):int((x+r)*k)]
    def coz(s,slots,hedef,rows):
        """hedef yuvaları doldurur; {yuva:hücre}"""
        hc=[(14+83*(c+.5),364+262/rows*(r+.5)) for r in range(rows) for c in range(4)];out={};dolu=lambda q:(abs(q-np.array([0xCD,0xBB,0x9F])).sum(2)>30).mean()>.12
        x,y=s.p(180,200);s.g.mouse.click(x,y);s.g.wait_for_timeout(900)
        kal=[h for h in hc if dolu(s.parca(h))]
        for t in hedef:
            for h in list(kal):
                q=s.parca(h);s.bir(h,slots[t]);z=s.parca(h)
                if abs(q-z).sum(2).mean()>60 and not dolu(z) or abs(q-z).sum(2).mean()>90: out[t]=h;kal.remove(h);break
            else: print('bulunamadı',t)
        return out
def ac2(o,lang,n,tohum=7,done=None):
    o.tohum=tohum;_=o.ac
    k=kayit(lang,level=n,done=[i for i in range(45) if i!=n] if done is None else done)
    if getattr(o,'c',0): o.c.close()
    o.c=o.b.new_context(**o.o,locale=lang);g=o.c.new_page();g.route('**://*.gstatic.com/**',yerel)
    g.add_init_script(TOHUM%tohum+";if(!localStorage.getItem('flutter.tidynook-v1'))localStorage.setItem('flutter.tidynook-v1',"+json.dumps(json.dumps(json.dumps(k)))+")")
    g.goto(f'http://localhost:{o.port}/?date=2026-10-10');g.wait_for_selector('flutter-view,flt-glass-pane',state='attached',timeout=30000);g.wait_for_timeout(4500)
    g.mouse.click(206,o.o['viewport']['height']-56);g.wait_for_timeout(2500);return g
from scipy import ndimage
def lekeler(t):
    a=im(t.g);k=t.k;y0,y1,x0,x1=[int(v*k) for v in (t.y0+5,t.y1-5,t.x0+5,t.x0+327*t.s)]
    m=a[y0:y1,x0:x1].sum(2)<330   # koyu kontur
    m=ndimage.binary_fill_holes(ndimage.binary_dilation(m,iterations=int(1.5*k)));l,n=ndimage.label(m);o=[]
    for i,s in enumerate(ndimage.find_objects(l),1):
        if (l[s]==i).sum()>250*k*k:
            cy,cx=ndimage.center_of_mass(l==i);o.append(((x0+cx)/k,(y0+cy)/k))
    return o
def yama(t,s):
    i=im(t.g);x,y=t.p(*s);k=t.k;r=15;return i[int((y-r)*k):int((y+r)*k),int((x-r)*k):int((x+r)*k)]
def doldur(t,slots,hedef):
    x,y=t.p(180,200);t.g.mouse.click(x,y);t.g.wait_for_timeout(900);tur=[s[0] for s in slots];bil={}
    for h in hedef:
        bx,by=t.p(slots[h][1],slots[h][2]);q=yama(t,slots[h][1:]);L=lekeler(t);ok=False
        L.sort(key=lambda c:0 if bil.get((round(c[0]/4),round(c[1]/4)))==tur[h] else (2 if (round(c[0]/4),round(c[1]/4)) in bil else 1))
        for c in L:
            m=t.g.mouse;m.move(*c);m.down();m.move((c[0]+bx)/2,(c[1]+by)/2);m.move(bx,by);m.move(bx,by);m.up();t.g.wait_for_timeout(420)
            z=yama(t,slots[h][1:])
            if abs(q-z).sum(2).mean()>45:
                ok=True;break
        if not ok: print('bulunamadı',h,tur[h],len(L),flush=True)
    t.g.mouse.move(5,5);t.g.wait_for_timeout(1300)
