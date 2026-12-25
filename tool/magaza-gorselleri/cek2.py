from g import *;import sys
L=json.load(open('slots.json'))
for l in sys.argv[1].split(','):
    o=Oyun(port=8800+['tr','en','de','ar'].index(l),h=800,dsf=3)
    for ad,n,hd in (('hero',44,[0,7,11,3,10]),('gizem',29,[0,3,5,10]),('cekmece',43,list(range(12))),('stil',22,None)):
        if l!='tr' and ad in('hero','gizem'): continue
        g=ac2(o,l,n);t=Tahta(g);doldur(t,L[n],hd or range(len(L[n])))
        if ad=='stil':
            g.wait_for_timeout(2500);g.mouse.click(206,606);g.wait_for_timeout(1200)
        g.screenshot(path=f'ham/{l}-{ad}.png');print(l,ad,flush=True)
    o.kapat()
