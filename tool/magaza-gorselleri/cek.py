from g import *;import sys
L=json.load(open('slots.json'));D=sys.argv[1].split(',');os.makedirs('ham',exist_ok=True)
for i,l in enumerate(D):
    o=Oyun(port=8790+['tr','en','de','ar'].index(l),h=800,dsf=2)
    for ad,n,hd in (('hero',44,[0,1,4,5,7,8,9,11]),('cekmece',43,list(range(12))),('gizem',29,[0,1,3,5,7,10]),('stil',22,None)):
        g=ac2(o,l,n);
        t=Tahta(g);doldur(t,L[n],hd or range(len(L[n])))
        if ad=='stil': g.wait_for_timeout(2500);g.screenshot(path=f'ham/{l}-stil0.png');g.mouse.click(206,515);g.wait_for_timeout(900)
        g.screenshot(path=f'ham/{l}-{ad}.png');print(l,ad,flush=True)
    g=o.ac(kayit(l));g.screenshot(path=f'ham/{l}-gun.png');o.kapat()
    o=Oyun(port=8790+['tr','en','de','ar'].index(l),h=1900,dsf=3);g=o.ac(kayit(l,done=list(range(45)),bonusDone=40));g.screenshot(path=f'ham/{l}-ev.png');o.kapat();print(l,'ev',flush=True)
