import re
src=open('/tmp/art.dart').read()
def rgba(f):
    m=re.match(r'rgba\((\d+),(\d+),(\d+),([\d.]+)\)',f)
    return f'fill="#{int(m[1]):02x}{int(m[2]):02x}{int(m[3]):02x}" fill-opacity="{m[4]}"' if m else f'fill="{f}"'
r=lambda x,y,w,h,rx,f:('rect',f'x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}"',f)
c=lambda x,y,q,f:('circle',f'cx="{x}" cy="{y}" r="{q}"',f)
e=lambda x,y,a,b,f:('ellipse',f'cx="{x}" cy="{y}" rx="{a}" ry="{b}"',f)
p=lambda pts,f:('polygon',f'points="{pts}"',f)
K={}
for l in src.splitlines():
    m=re.match(r"\s*k\('([\w-]+)', '[^']+', (\[.*\])\);",l)
    if m:
        try: K[m[1]]=eval(m[2],{'r':r,'c':c,'e':e,'p':p})
        except Exception as x: pass
def esya(k,x,y,s,a):
    P=K[k];kat=lambda ek:''.join(f'<{t} {g} {ek}/>' for t,g,f in P if not f.startswith('rgba'))
    return (f'<g transform="translate({x} {y}) rotate({a}) scale({s})">'+kat('fill="#2F2A44" stroke="#2F2A44" stroke-width="8" stroke-linejoin="round"')+kat('fill="#fff" stroke="#fff" stroke-width="4.4" stroke-linejoin="round"')+''.join(f'<{t} {g} {rgba(f)}/>' for t,g,f in P)+'</g>')
