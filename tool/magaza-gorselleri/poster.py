import sys,os,base64
from PIL import Image,ImageDraw
from playwright.sync_api import sync_playwright
from sanat import esya
B='/home/claude/tmp/tidyweb/'
T={
'tr':[("Her şeyin bir","yeri var","Süre yok, kaybetmek yok"),("13 odalı","evini döşe","45 el yapımı bölüm"),("Bahçesi var,","serası var","Günlük kutularla tavşan da gelir"),("Kutuyu doldur,","çekmece açılsın","Kutunun içinde bir kutu daha"),("Renk yok,","şekle bak","Gizemli kutular"),("Tarzını","sen seç","Her eşyanın üç görünümü var"),("Her gün","yeni bir kutu","Günlük görevler, sonsuz bonus kutular")],
'en':[("A spot for","everything","No timers, no way to lose"),("Furnish your","13-room home","45 handmade levels"),("With a garden","and a greenhouse","Daily boxes even bring a bunny"),("Fill the box,","open the drawer","A box inside the box"),("No colours,","just shapes","Mystery boxes"),("Pick your","own style","Three looks for every piece"),("A new box","every day","Daily tasks, endless bonus boxes")],
'de':[("Alles hat","seinen Platz","Kein Zeitlimit, kein Verlieren"),("Richte dein","Zuhause ein","13 Zimmer, 45 handgemachte Level"),("Mit Garten und","Gewächshaus","Tagesboxen bringen sogar ein Häschen"),("Karton füllen,","Schublade auf","Eine Box in der Box"),("Keine Farben,","nur Formen","Geheimboxen"),("Wähle deinen","eigenen Stil","Jedes Stück gibt es in drei Stilen"),("Jeden Tag","eine neue Box","Tagesaufgaben, endlose Bonusboxen")],
'ar':[("لكل شيء","مكان","بلا وقت محدد وبلا خسارة"),("أثّث بيتك","من 13 غرفة","45 مرحلة مصممة يدوياً"),("مع حديقة","ودفيئة","وصناديق اليوم تجلب لك أرنباً"),("املأ الصندوق","ليُفتح الدرج","صندوق داخل الصندوق"),("بلا ألوان،","الشكل فقط","صناديق غامضة"),("اختر","أسلوبك","ثلاثة أنماط لكل قطعة أثاث"),("كل يوم","صندوق جديد","مهام يومية وصناديق إضافية بلا نهاية")]}
# duvar, duvar çizgisi, zemin, zemin çizgisi, başlık, vurgu
R=[('#FFE9C4','#FFDFAE','#C98A5E','#B4774D','#3B2A20','#A93A22'),('#CDEBE3','#CDEBE3','#8FC58F','#7DB57F','#23423A','#A93A22'),('#BFE6E0','#BFE6E0','#86BD86','#76AE78','#23423A','#A93A22'),
('#F8D3DA','#F4C5CE','#B9735C','#A5624D','#4A2430','#A32A4A'),('#DDD3F0','#D2C6EA','#8E6F9E','#7E608E','#35244A','#6A3C9A'),('#CFEBDD','#C0E3D1','#C08A62','#AB7650','#1F4034','#1F6E50'),('#FFD9BF','#FFCDAD','#B56A4C','#A1593D','#4A2618','#A93A22')]
SUS=[[('carrot',80,560,2.3,-24),('tomato',1000,640,2.5,14),('radish',985,1700,2.4,24),('mushroom',95,1720,2.6,-14)],[],[],
[('daisy',90,640,2.3,-18),('tulip-rose',1000,560,2.3,16),('tulip-sun',985,1700,2.2,22),('tulip-lav',90,1690,2.2,-22)],
[('pear',85,600,2.5,-14),('cherries',995,570,2.4,14),('strawberry',985,1730,2.6,18),('lemon',100,1730,2.2,-16)],
[('teacup',110,640,2.2,-10),('yarn-rose',975,560,2.3,12),('tea-mint',985,1690,2.2,16),('book1',95,1700,2,-12)],
[('gift-rose',110,600,2.4,-12),('rocket',985,560,2.1,18),('duck',975,1730,2.4,8),('ball',100,1730,2.4,-8)]]
def b64(f): return 'data:image/png;base64,'+base64.b64encode(open(f,'rb').read()).decode()
def kes(src,dst,kutu,k):
    im=Image.open(src).convert('RGB').crop([int(v*k) for v in kutu]);w,h=im.size
    a=im.convert('RGB');bg=a.getpixel((2,2));m=Image.new('RGB',(w+2,h+2),bg);m.paste(a,(1,1))
    ImageDraw.floodfill(m,(0,0),(1,254,3),thresh=26)
    import numpy as np
    n=np.asarray(m)[1:-1,1:-1];al=(~((n[...,0]==1)&(n[...,1]==254)&(n[...,2]==3))).astype('uint8')*255
    from PIL import ImageFilter
    A=Image.fromarray(al).filter(ImageFilter.MinFilter(3)).filter(ImageFilter.GaussianBlur(.8));a.putalpha(A);a.save(dst)
def tepe(src,k):
    im=Image.open(src).convert('RGB')
    for y in range(int(225*k),int(330*k)):
        q=im.getpixel((int(206*k),y))
        if sum(q)<220: return y/k
def kart(src,dst,k):
    im=Image.open(src).convert('RGB');n=lambda y:im.getpixel((int(52*k),int(y*k)))
    ys=[y for y in range(200,712) if sum(abs(a-b) for a,b in zip(n(y),(255,252,246)))<6];assert ys
    a,b=ys[0]-7,ys[-1]+7
    m=Image.new('L',im.size,0);d=ImageDraw.Draw(m);rr=lambda x0,y0,x1,y1,q:d.rounded_rectangle([v*k for v in (x0,y0,x1,y1)],q*k,fill=255)
    rr(54.5,139,357.5,421,26);rr(45.5,a,370,b,28)
    im.putalpha(m);im.crop([int(v*k) for v in (26,128,386,722)]).save(dst);print('kart',a,b)
def html(l,i):
    d,dc,z,zc,mu,vu=R[i];a,b,s=T[l][i];rtl=l=='ar';W,H=1080,1920
    zy=1500 if i not in(1,2) else (99999 if i==1 else 1846)
    bg=f'<rect width="{W}" height="{H}" fill="{d}"/>'
    if i not in(1,2): bg+=''.join(f'<rect x="{x}" width="60" height="{zy}" fill="{dc}"/>' for x in range(0,W,120))
    else: bg+=''.join(f'<g fill="#fff" opacity=".75"><ellipse cx="{x}" cy="{y}" rx="{90*k}" ry="{30*k}"/><ellipse cx="{x+20*k}" cy="{y-24*k}" rx="{44*k}" ry="{34*k}"/></g>' for x,y,k in ((130,640,1.1),(980,560,1.3),(60,1250,1),(1040,1300,1)))
    if zy<H: bg+=f'<rect y="{zy}" width="{W}" height="{H-zy}" fill="{z}"/>'+('' if i==2 else f'<rect y="{zy-26}" width="{W}" height="26" fill="#FFF8EA"/>'+''.join(f'<rect y="{y}" width="{W}" height="5" fill="{zc}"/>' for y in range(zy+80,H,92)))
    g=''
    P=f'{B}ham/{l}-'
    if i in(1,2):
        f=f'{B}ara/{l}-ev{i}.png';t=tepe(P+'ev.png',3)-252;kes(P+'ev.png',f,(6,246+t,406,820+t) if i==1 else (6,1053+t,406,1672+t),3)
        g=f'<img src="{b64(f)}" style="position:absolute;left:20px;width:1040px;{"top:452px" if i==1 else "bottom:52px;width:900px;left:90px"}">'
    elif i in(0,3,4,5):
        f=f'{B}ara/{l}-t{i}.png';k=Image.open((f'{B}ham/tr-' if i in(0,4) else P)+['hero','','','cekmece','gizem','stil'][i]+'.png').width/412;kes((f'{B}ham/tr-' if i in(0,4) else P)+['hero','','','cekmece','gizem','stil'][i]+'.png',f,(26,128,386,722),k)
        if i==5: kart(P+'stil.png',f,k)
        g=f'<img src="{b64(f)}" style="position:absolute;left:100px;top:446px;width:880px;filter:drop-shadow(0 22px 20px rgb(60 30 20/.28))">'
    else:
        g=f'<div style="position:absolute;left:172px;top:470px;width:708px;transform:rotate(2deg);border:14px solid #3A2A20;border-radius:74px;overflow:hidden;box-shadow:0 30px 50px rgb(60 30 20/.35)"><img src="{b64(P+"gun"+".png")}" style="display:block;width:708px"></div>'
    sus=''.join(esya(*q) for q in SUS[i])
    return f'''<!doctype html><meta charset=utf-8><style>@font-face{{font-family:B;src:url(data:font/ttf;base64,{FONT}) format("truetype");font-weight:400 800}}
*{{box-sizing:content-box;margin:0}}body{{width:{W}px;height:{H}px;overflow:hidden;position:relative;font-family:B}}
h1{{position:absolute;top:{78 if not rtl else 74}px;left:40px;right:40px;text-align:center;font-weight:800;font-size:{132 if not rtl else 122}px;line-height:{1.0 if not rtl else 1.12};letter-spacing:{'-.02em' if not rtl else 0};color:{mu}}}h1 b{{color:{vu};font-weight:800}}h1 span{{white-space:nowrap}}
p{{position:absolute;top:366px;left:40px;right:40px;text-align:center;font-weight:600;font-size:46px;line-height:1.2;color:{mu}}}</style>
<svg width={W} height={H} style="position:absolute;inset:0">{bg}</svg>{g}<svg width={W} height={H} style="position:absolute;inset:0">{sus}</svg>
<h1 lang={l} dir={'rtl' if rtl else 'ltr'}><span>{a}</span><br><span><b>{b}</b></span></h1><p lang={l} dir={'rtl' if rtl else 'ltr'}>{s}</p>'''
FONT=base64.b64encode(open(B+'BalooBhaijaan2.ttf','rb').read()).decode()
if __name__=='__main__':
    os.makedirs(B+'ara',exist_ok=True);os.makedirs(B+'cikti',exist_ok=True)
    with sync_playwright() as p:
        b=p.chromium.launch();g=b.new_page(viewport={'width':1080,'height':1920})
        for l in sys.argv[1].split(','):
            for i in range(7):
                g.set_content(html(l,i));g.wait_for_timeout(250)
                m=g.evaluate("(()=>{let k=1;document.querySelectorAll('h1 span').forEach(e=>k=Math.min(k,990/e.getBoundingClientRect().width));if(k<1){const h=document.querySelector('h1');h.style.fontSize=parseFloat(getComputedStyle(h).fontSize)*k+'px'}const p=document.querySelector('p'),r=document.createRange();r.selectNodeContents(p);return [k,r.getBoundingClientRect().width,p.offsetHeight]})()")
                g.screenshot(path=f'{B}ara/x.png');Image.open(f'{B}ara/x.png').convert('RGB').save(f'{B}cikti/{l}-{i+1}.png');print(l,i+1,[round(v,2) for v in m])
            S=Image.new('RGB',(7*400,700),'white')
            for i in range(7): S.paste(Image.open(f'{B}cikti/{l}-{i+1}.png').resize((390,693),Image.LANCZOS),(i*400,3))
            S.save(f'{B}cikti/_{l}.png')
