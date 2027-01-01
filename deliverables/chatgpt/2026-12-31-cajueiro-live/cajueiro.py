"""Cajueiro Soundworks • G6 LLC. Python adaptation of the project's Web Audio layers."""
import math,random,sys,os,subprocess,threading
import numpy as np
from scipy.signal import lfilter,iirpeak,butter
from PIL import Image,ImageDraw,ImageFont
from reportlab.graphics.barcode.qr import QrCodeWidget
from math import sin,cos,pi
W,H,F,R=1280,720,10,44100
rng=random.Random(37)
url='https://totogt.github.io/geometry/#walk'
bg=Image.new('RGB',(W,H))
d=ImageDraw.Draw(bg)
for y in range(H):
    a=min(1,y/465)
    c=[int(x+(z-x)*a) for x,z in zip((16,48,56),(101,148,133))]
    if y>=464:c=[int(x*(1-.68*(y-464)/256)) for x in (59,105,98)]
    d.line((0,y,W,y),tuple(c))
def circle(x,y,r,c):d.ellipse((x-r,y-r,x+r,y+r),fill=c)
circle(910,264,131,'#c3b494')
circle(910,264,127,'#f8daa6')
for j in range(3):
 for x in range(-5,1300,7):
    rr=17+13*j
    y=415-28*j+39*sin(x/130+j)+rng.uniform(-11,12)
    if j and x<680: y+=52
    c=['#729487','#47776e','#2d5855'][j]
    circle(x,y,rr,c);d.rectangle((x-12,y,x+12,max(y,462)),fill=c)
# Bridge with open arches
for x in range(525,1310):
 arch=abs((x-590)%230-115)
 top=379+.00014*(x-935)**2
 bottom=465-62*math.sqrt(max(0,1-(arch/97)**2))
 d.line((x,top,x,max(top+9,bottom)),fill='#193d40')
 d.point((x,top),fill='#eac498')
for x in range(0,1300,3):
 y=464+12*sin(x/76)
 d.line((x,456,x+3,y+6),fill='#1c4645',width=4)
for i in range(1000):
 x=rng.randrange(W);y=rng.randrange(480,718)
 d.line((x,y,x+rng.randrange(3,33),y),fill=rng.choice(['#34625d','#396961','#265551']))
def branch(x,y,L,a,n):
 X,Y=x+L*cos(a),y+L*sin(a)
 d.line((x,y,X,Y),fill='#152f34',width=max(2,int(n**1.7)))
 if n>1:
    for u in [-.43,.36]:branch(X,Y,L*rng.uniform(.65,.85),a+u+rng.uniform(-.21,.21),n-1)
 else:
    for _ in range(29):
        xx,yy=X+rng.gauss(0,18),Y+rng.gauss(0,12)
        if xx>660:circle(xx,yy,rng.uniform(2,8),rng.choice(['#be7c72','#e4a593','#f5c5a9','#d99385']))
branch(1320,353,190,-2.03,7)
branch(1240,-24,176,2.92,6)
shade=Image.new('RGBA',bg.size);g=ImageDraw.Draw(shade)
for x in range(W):g.line((x,0,x,H),fill=(9,35,42,int(200*max(0,1-(x/790)**2))))
bg=Image.alpha_composite(bg.convert('RGBA'),shade).convert('RGB');d=ImageDraw.Draw(bg)
def label(x,y,txt,size,style='Sans',color='#fff4dc',draw=None):
 font=ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVu'+style+'.ttf',size)
 (draw or d).text((x,y),txt,font=font,fill=color,anchor='lt')
label(64,63,'dm³   /   SOUNDWORKS                                 G6 LLC',18,'Sans-Bold','#f1c18d')
label(60,130,'Cajueiro',88,'Serif')
label(65,246,'Walking meditation',34,'Serif')
label(66,301,'Meditação em movimento',24,'Sans','#b6ddd0')
d.line((66,360,154,360),fill='#ebbc8c',width=3)
label(66,393,'BRANCH BROOK PARK   •   NEWARK, NJ',19,'Sans-Bold')
q=QrCodeWidget(url);q.qr.make();N=len(q.qr.modules)
d.rectangle((64,518,211,665),fill='white')
for j,row in enumerate(q.qr.modules):
 for i,b in enumerate(row):
    if b:d.rectangle((80+4*i,534+4*j,83+4*i,537+4*j),fill='#0d2b32')
label(239,533,'Explore the walk',25,'Sans-Bold')
label(239,580,'totogt.github.io/geometry/#walk',20)
label(239,622,'Workshop links in the description',18,'Sans','#c0dfd8')
petals=[(rng.uniform(790,1470),rng.uniform(0,760),rng.uniform(8,23)) for _ in range(38)]
def frame(t):
 im=bg.copy();p=ImageDraw.Draw(im,'RGBA')
 for i,(x,y,v) in enumerate(petals):
    xx=755+(x-755-t*5)%580+20*sin(i+t*.5);yy=(y+v*t)%760-20
    p.ellipse((xx,yy,xx+3+abs(4*sin(t+i)),yy+4),fill=(255,208,180,165))
 for j in range(50):
    x=903+sin(j*14+t*.4)*(15+j*2.4);y=480+4*j
    p.line((x,y,x+10+8*sin(j+t*.7),y),fill=(254,211,147,70+int(46*sin(j+t))),width=2)
 prompts=['Walk at your own pace.','Caminhe no seu ritmo.','Listen for the water.','Escute a água.','Pause beneath the trees.','Faça uma pausa sob as árvores.']
 fade=min(1,(t%45)/3,(45-t%45)/3)
 label(67,446,prompts[int(t//45)%6],23,'Serif',(255,230,205,int(255*fade)),p)
 return im
class Filter:
 def __init__(self,b,a):self.b=b;self.a=a;self.z=np.zeros(max(len(a),len(b))-1)
 def __call__(self,x):
    y,self.z=lfilter(self.b,self.a,x,zi=self.z);return y
def sound():
 rng=np.random.default_rng()
 def pink():
    filters=[Filter([g],[1,-k]) for k,g in zip([.99886,.99332,.969,.8665,.55,-.7616],[.0555179,.0750759,.153852,.3104856,.5329522,-.016898])]
    lag=Filter([0,.115926],[1])
    def gen():
        x=rng.uniform(-1,1,R)
        return .11*(sum(f(x) for f in filters)+lag(x)+.5362*x)
    return gen
 ocean,mangrove=pink(),pink()
 bp=Filter(*butter(1,[60,400],fs=R,btype='bandpass'))
 low=Filter(*iirpeak(85,5,fs=R))
 n=0;phase=0
 while True:
    t=n+np.arange(R)/R
    a=bp(ocean())*(.30+.20*np.sin(.05*2*pi*t))
    b=low(mangrove())*(.2+.15*np.sin(.12*2*pi*t))
    phasevec=phase+np.cumsum(2*pi*110*(1+.15*np.sin(1.8393*.25*t))/R)
    phase=phasevec[-1]%(2*pi)
    layers=.10*np.sin(2*pi*111*t)+.09*np.sin(2*pi*117*t)+.08*np.sin(phasevec)
    y=(a+2*b+.115*layers)*np.minimum(t/3,1)
    yield (.82*np.tanh(2*y)).astype('<f4').tobytes()
    n+=1
def render(live):
 target='Cajueiro-preview.mp4'
 if live:
    target=sys.stdin.readline().strip()
    if not target.startswith('rtmps://') or len(target)<32:sys.exit('Supply the full private YouTube RTMPS ingest URL through stdin.')
 rd,wr=os.pipe()
 args=['ffmpeg','-nostdin','-hide_banner','-loglevel','error','-y']
 if live:args+=['-re']
 args+=["-thread_queue_size","32","-f","rawvideo",'-s','1280x720','-pix_fmt','rgb24','-r',str(F),'-i','pipe:0',*(['-re'] if live else []),"-thread_queue_size","64",'-f','f32le','-ar',str(R),'-ac','1','-i','pipe:'+str(rd),'-vf','fps=30,format=yuv420p','-c:v','libx264','-preset','veryfast','-threads','3','-g','60','-keyint_min','60','-sc_threshold','0','-b:v','3000k','-maxrate','3000k','-bufsize','6000k','-c:a','aac','-ac','2','-b:a','128k']
 args+=['-shortest','-f','flv',target] if live else ['-t','20','-af','afade=t=out:st=18:d=2','-movflags','+faststart',target]
 proc=subprocess.Popen(args,stdin=subprocess.PIPE,pass_fds=(rd,),stderr=subprocess.DEVNULL if live else None)
 os.close(rd)
 def feed():
    try:
        with os.fdopen(wr,'wb') as f:
            for j,chunk in enumerate(sound()):
                if not live and j>=20:break
                f.write(chunk)
    except BrokenPipeError:pass
 thread=threading.Thread(target=feed);thread.start()
 try:
    i=0
    while live or i<20*F:
        proc.stdin.write(frame(i/F).tobytes());i+=1
 except BrokenPipeError:pass
 finally:
    try:proc.stdin.close()
    except BrokenPipeError:pass
    rc=proc.wait();thread.join()
    if rc or live:sys.exit(1)
if __name__=='__main__':render(sys.argv[1:]==['--live'])
