#!/usr/bin/env python3
"""Cajueiro • G6 LLC. Grows a cashew tree and plays the Book 3 G6 drone.

  python3 cajueiro.py            30 s preview video (Cajueiro-preview.mp4)
  python3 cajueiro.py --poster   social poster      (Cajueiro-poster.png)
  python3 cajueiro.py --live     YouTube Live; reads the RTMPS ingest URL from stdin

Needs: ffmpeg, numpy, scipy, pillow, reportlab.
Sound is a port of AXLE/book3/g6-drone-machine.html (canonical settings).
"""
import math, os, random, subprocess, sys, threading
import numpy as np
from scipy.signal import lfilter
from PIL import Image, ImageDraw, ImageFont
from reportlab.graphics.barcode.qr import QrCodeWidget

FPS, RATE = 10, 44100
URL = 'https://grossi-ops.github.io/cajueiro/NYFA/workshops/cajueiro-workshops-poster.html'
CREAM, GOLD, MINT = '#fff4dc', '#f3c48b', '#bfe3d5'

# ---------------------------------------------------------------- the tree
# Tree coordinates: x = 0 at the first trunk, y = 0 at the ground, up is negative.

def build_tree(seed=7):
    """Return drawing items (birth 0..1, kind, data) and the fruit list."""
    rng = random.Random(seed)
    items, fruit = [], []
    bark = ['#4a2f22', '#5a3a28', '#3d271d']
    greens = ['#1f5c3a', '#2a7046', '#38824c', '#4d9453', '#6aa65a']

    def bez(p0, p1, p2, t):
        return tuple((1-t)**2*a + 2*(1-t)*t*b + t*t*c for a, b, c in zip(p0, p1, p2))

    def limb(p0, p1, p2, w0, w1, t0, t1, steps=22):
        prev, colour = p0, rng.choice(bark)
        for i in range(1, steps+1):
            u = i/steps
            cur = bez(p0, p1, p2, u)
            items.append((t0+(t1-t0)*u, 'wood', (prev, cur, w0+(w1-w0)*u, colour)))
            prev = cur

    def crown(x, y, t, r, n):
        for _ in range(n):
            a, d = rng.uniform(0, 2*math.pi), math.sqrt(rng.random())*r
            lx, ly = x+math.cos(a)*d*1.35, y+math.sin(a)*d*.75
            shade = min(4, max(0, int(2 - (ly-y)/r*2 + rng.uniform(-1, 1.6))))
            items.append((min(1, t+rng.uniform(0, .16)), 'leaf',
                          (lx, ly, rng.uniform(-1.2, 1.2), rng.uniform(8, 15), greens[shade])))
        if rng.random() < .8:
            for _ in range(rng.randint(1, 3)):
                fruit.append((min(1, t+rng.uniform(.18, .30)),
                              x+rng.uniform(-r, r), y+rng.uniform(r*.1, r*.8),
                              rng.uniform(8, 12), rng.choice(['#e4452f', '#f08a24', '#f4c030', '#d8333f']),
                              rng.uniform(0, 6.28)))

    limb((0, 0), (-18, -55), (4, -130), 46, 30, 0, .12)
    # Limbs reach out, touch the ground, root, and rise again.
    for side in (-1, 1):
        for reach, lift, t0 in ((150, 265, .10), (270, 200, .14), (365, 135, .18)):
            end = (side*reach*rng.uniform(.93, 1.07), -lift*rng.uniform(.2, .4) if reach < 300 else 0)
            ctrl = (side*reach*.48, -lift*1.35)
            start = (3, -115)
            limb(start, ctrl, end, 22, 10, t0, t0+.34)
            for u in (.24, .42, .6, .76):
                x, y = bez(start, ctrl, end, u)
                tip = (x+side*rng.uniform(5, 55), y-rng.uniform(35, 80))
                t = t0+.34*u
                limb((x, y), (x+side*8, y-40), tip, 8, 3, t, t+.14, 10)
                crown(tip[0], tip[1], t+.12, rng.uniform(40, 58), 150)
            if end[1] == 0:
                for k in (-14, 0, 13):
                    limb(end, (end[0]+k, 5), (end[0]+k*2.4, 14), 6, 1, t0+.34, t0+.42, 8)
                top = (end[0]+side*22, -118)
                limb(end, (end[0]+side*34, -55), top, 11, 5, t0+.36, t0+.52, 14)
                crown(top[0], top[1]-15, t0+.52, 52, 200)
            else:
                crown(end[0], end[1]-20, t0+.34, 45, 150)
    for x, y in ((0, -255), (-70, -235), (80, -240), (0, -180)):
        limb((3, -120), (x*.3, y*.8), (x, y), 14, 4, .2, .42, 14)
        crown(x, y, .40, 62, 230)
    items.sort(key=lambda i: i[0])
    return items, fruit


class Tree:
    """Draws the tree incrementally at 2x, so growth stays cheap and smooth."""
    def __init__(self, size, origin, scale):
        self.size, self.origin, self.scale = size, origin, scale
        self.items, self.fruit = build_tree()
        self.reset()

    def reset(self):
        self.big = Image.new('RGBA', (self.size[0]*2, self.size[1]*2))
        self.small, self.n = None, 0

    def xy(self, x, y, k=2):
        return ((self.origin[0]+x*self.scale)*k, (self.origin[1]+y*self.scale)*k)

    def grow(self, g):
        d, s = ImageDraw.Draw(self.big), self.scale*2
        while self.n < len(self.items) and self.items[self.n][0] <= g:
            _, kind, v = self.items[self.n]
            if kind == 'wood':
                a, b, w, colour = v
                p, q, r = self.xy(*a), self.xy(*b), w*s/2
                d.line((p, q), fill=colour, width=max(1, int(w*s)))
                d.ellipse((q[0]-r, q[1]-r, q[0]+r, q[1]+r), fill=colour)
            else:
                x, y, ang, L, colour = v
                c, si = math.cos(ang), math.sin(ang)
                shape = ((-1, 0), (-.4, -.5), (.4, -.55), (1, 0), (.4, .55), (-.4, .5))
                d.polygon([self.xy(x+(u*c-w*si)*L, y+(u*si+w*c)*L) for u, w in shape], fill=colour)
                d.line((self.xy(x-c*L*.8, y-si*L*.8), self.xy(x+c*L*.8, y+si*L*.8)), fill='#9cc47a', width=1)
            self.n += 1
            self.small = None
        if self.small is None:
            self.small = self.big.reduce(2)
        return self.small

    def paint(self, image, g, t):
        image.paste(self.grow(g), (0, 0), self.grow(g))
        d = ImageDraw.Draw(image)
        for birth, x, y, r, colour, phase in self.fruit:
            ripe = min(1, max(0, (g-birth)/.08))
            if not ripe:
                continue
            r *= ripe
            sway = math.sin(t*.9+phase)*2.5
            def P(u, v):
                return self.xy(x+u*r+sway*(v+1.4)/2.4, y+v*r, 1)
            d.line((P(0, -1.9), P(0, -.9)), fill='#3d271d', width=2)
            d.polygon([P(*p) for p in ((-.35, -1), (.35, -1), (.6, -.3), (.95, .45), (.7, 1),
                                       (0, 1.2), (-.7, 1), (-.95, .45), (-.6, -.3))],
                      fill=colour, outline='#7a1f1c')
            d.polygon([P(*p) for p in ((-.5, 1.15), (.05, 1.25), (.5, 1.5), (.45, 2), (0, 2.1),
                                       (-.15, 1.75), (-.55, 1.6))], fill='#a9997a', outline='#4f4334')

# ---------------------------------------------------------------- pictures

def font(size, serif=False, bold=False):
    linux = '/usr/share/fonts/truetype/dejavu/DejaVu' + ('Serif' if serif else 'Sans') + ('-Bold' if bold else '') + '.ttf'
    mac = '/System/Library/Fonts/Supplemental/' + ('Georgia' if serif else 'Arial') + (' Bold' if bold else '') + '.ttf'
    for path in (linux, mac):
        if os.path.exists(path):
            return ImageFont.truetype(path, size)
    sys.exit('No usable font found.')


def text(d, xy, s, size, colour=CREAM, serif=False, bold=False, anchor='la'):
    d.text(xy, s, font=font(size, serif, bold), fill=colour, anchor=anchor)


def scene(w, h, ground):
    """Sunset sky, sun, sea at Pirangi and sand."""
    im = Image.new('RGB', (w, h))
    d = ImageDraw.Draw(im)
    stops = [(0, (13, 35, 55)), (.55, (74, 92, 110)), (.82, (214, 136, 96)), (1, (247, 196, 128))]
    sea = int(ground-h*.09)
    for y in range(sea):
        a = y/sea
        for (p, c), (q, e) in zip(stops, stops[1:]):
            if p <= a <= q:
                d.line((0, y, w, y), fill=tuple(int(m+(n-m)*(a-p)/(q-p)) for m, n in zip(c, e)))
    d.ellipse((w*.72-70, sea-115, w*.72+70, sea+25), fill='#fbdc9a')
    d.rectangle((0, sea, w, h), fill='#1e5f68')
    rng = random.Random(3)
    for _ in range(420):
        x, y = rng.randrange(w), rng.randrange(sea, int(ground))
        d.line((x, y, x+rng.randrange(6, 40), y), fill=rng.choice(['#3d8a8c', '#2d747a', '#e7b583']))
    d.polygon([(0, ground-14)] + [(x, ground-14+7*math.sin(x/90)) for x in range(0, w+20, 20)]
              + [(w, h), (0, h)], fill='#b98a5c')
    for _ in range(2600):
        x, y = rng.randrange(w), rng.randrange(int(ground), h)
        d.point((x, y), fill=rng.choice(['#d2a676', '#9b7049']))
    return im


def qr(d, x, y, cell):
    code = QrCodeWidget(URL)
    code.qr.make()
    n = len(code.qr.modules)
    d.rectangle((x, y, x+(n+8)*cell, y+(n+8)*cell), fill='white')
    for j, row in enumerate(code.qr.modules):
        for i, dark in enumerate(row):
            if dark:
                px, py = x+(i+4)*cell, y+(j+4)*cell
                d.rectangle((px, py, px+cell-1, py+cell-1), fill='#0d2b32')
    return (n+8)*cell


def video_background():
    im = scene(1280, 720, 642)
    shade = Image.new('RGBA', im.size)
    g = ImageDraw.Draw(shade)
    for x in range(620):
        g.line((x, 0, x, 720), fill=(7, 25, 36, int(215*(1-(x/620)**2))))
    im = Image.alpha_composite(im.convert('RGBA'), shade).convert('RGB')
    d = ImageDraw.Draw(im)
    text(d, (50, 40), 'G6 LLC  ·  NEWARK, NJ', 17, GOLD, bold=True)
    text(d, (46, 72), 'Cajueiro', 86, serif=True)
    text(d, (50, 180), 'Five free bilingual workshops', 27, serif=True)
    text(d, (50, 218), 'Cinco oficinas gratuitas e bilíngues', 20, MINT)
    text(d, (50, 272), 'During cherry blossom season 2027', 24, GOLD, bold=True)
    text(d, (50, 312), 'Venue to be announced', 18)
    size = qr(d, 50, 452, 3)
    text(d, (64+size, 466), 'Workshop details', 22, bold=True)
    text(d, (64+size, 498), 'Scan the code', 17, MINT)
    text(d, (64+size, 524), 'g6llc@proton.me', 17)
    text(d, (50, 690), 'Fiscally sponsored by the New York Foundation for the Arts', 14, CREAM)
    return im


def poster():
    im = scene(1080, 1350, 1035)
    Tree((1080, 1350), (540, 1025), 1.16).paint(im, 1.0, 0)
    d = ImageDraw.Draw(im)
    text(d, (540, 40), 'G6 LLC  ·  NEWARK, NJ', 24, GOLD, bold=True, anchor='ma')
    text(d, (540, 80), 'Cajueiro', 150, serif=True, anchor='ma')
    text(d, (540, 265), 'Five free bilingual workshops', 44, serif=True, anchor='ma')
    text(d, (540, 325), 'Cinco oficinas gratuitas e bilíngues', 30, MINT, anchor='ma')
    text(d, (540, 430), 'During cherry blossom season 2027', 48, GOLD, bold=True, anchor='ma')
    d.rectangle((0, 1085, 1080, 1350), fill='#0d2b32')
    size = qr(d, 50, 1105, 4)
    text(d, (80+size, 1120), 'Workshop details', 34, GOLD, bold=True)
    text(d, (80+size, 1170), 'Venue to be announced', 27)
    text(d, (80+size, 1215), 'Scan for details  ·  g6llc@proton.me', 24, MINT)
    text(d, (80+size, 1265), 'Fiscally sponsored by the New York', 20)
    text(d, (80+size, 1292), 'Foundation for the Arts', 20)
    im.save('Cajueiro-poster.png')


PROMPTS = ['One root touches the ground. It holds.', 'Uma raiz toca o chão. Ela sustenta.',
           'Bilingual. No prior math required.', 'Bilíngue. Sem pré-requisitos.',
           'Pirangi’s cashew tree: one organism.', 'O cajueiro de Pirangi: um só organismo.']

# ---------------------------------------------------------------- sound

def lowpass(cutoff, q_db=1.5):
    """Same response as a Web Audio lowpass BiquadFilterNode (Q is in dB there)."""
    w = 2*math.pi*cutoff/RATE
    alpha, c = math.sin(w)/(2*10**(q_db/20)), math.cos(w)
    b = np.array([(1-c)/2, 1-c, (1-c)/2])
    a = np.array([1+alpha, -2*c, 1-alpha])
    return b/a[0], a/a[0]


def drone():
    """One second of samples at a time: C 63, K 84, F 126, U 168, g6 33 Hz."""
    layers = [('root', 63, .60), ('k', 84, .45), ('fold', 126, .35), ('unfold', 168, .25), ('g6', 33, .30)]
    filters = {name: [*lowpass(f*4), np.zeros(2)] for name, f, _ in layers}
    n, phase = 0, 0.0
    while True:
        t = n + np.arange(RATE)/RATE
        mix = 0
        for name, f, vol in layers:
            if name == 'root':          # sawtooth with a 7.83 Hz, ±0.8 Hz wobble
                ph = phase + np.cumsum(2*np.pi*(f + .8*np.sin(2*np.pi*7.83*t))/RATE)
                phase = ph[-1] % (2*np.pi)
                x = (2/np.pi)*sum((-1)**(k+1)*np.sin(k*ph)/k for k in range(1, 31))
            else:
                x = np.sin(2*np.pi*f*t)
            b, a, z = filters[name]
            y, filters[name][2] = lfilter(b, a, x, zi=z)
            if name == 'g6':            # 6 s pulse
                vol = vol + .15*np.sin(2*np.pi*t/6)
            mix = mix + vol*y
        mix *= np.minimum(t/3, 1)
        yield np.clip(.53*mix, -.89, .89).astype('<f4').tobytes()
        n += 1

# ---------------------------------------------------------------- video

def render(live):
    target = 'Cajueiro-preview.mp4'
    if live:
        target = sys.stdin.readline().strip()
        if not target.startswith('rtmps://') or len(target) < 32:
            sys.exit('Supply the full private YouTube RTMPS ingest URL through stdin.')
    background, tree = video_background(), Tree((1280, 720), (905, 636), .86)
    grow_s, cycle_s = (24, None) if not live else (60, 600)   # live: regrow every 10 minutes
    read_fd, write_fd = os.pipe()
    pace = ['-re'] if live else []
    args = ['ffmpeg', '-nostdin', '-hide_banner', '-loglevel', 'error', '-y',
            *pace, '-thread_queue_size', '32', '-f', 'rawvideo', '-pix_fmt', 'rgb24',
            '-s', '1280x720', '-r', str(FPS), '-i', 'pipe:0',
            *pace, '-thread_queue_size', '64', '-f', 'f32le', '-ar', str(RATE), '-ac', '1',
            '-i', f'pipe:{read_fd}', '-vf', 'fps=30,format=yuv420p',
            '-c:v', 'libx264', '-preset', 'veryfast', '-g', '60', '-keyint_min', '60',
            '-sc_threshold', '0', '-b:v', '3000k', '-maxrate', '3000k', '-bufsize', '6000k',
            '-c:a', 'aac', '-ac', '2', '-b:a', '128k']
    args += ['-shortest', '-rw_timeout', '15000000', '-f', 'flv', target] if live else \
            ['-t', '30', '-af', 'afade=t=out:st=28:d=2', '-movflags', '+faststart', target]
    proc = subprocess.Popen(args, stdin=subprocess.PIPE, stderr=subprocess.PIPE, pass_fds=(read_fd,))
    os.close(read_fd)

    def errors():     # keep ffmpeg's messages, never the stream key
        secrets = [target, target.rsplit('/', 1)[-1]] if live else []
        for line in proc.stderr:
            line = line.decode(errors='replace')
            for s in secrets:
                line = line.replace(s, '[hidden]')
            sys.stderr.write(line)
            sys.stderr.flush()

    def feed():
        try:
            with os.fdopen(write_fd, 'wb') as pipe:
                for second, chunk in enumerate(drone()):
                    if not live and second >= 30:
                        break
                    pipe.write(chunk)
        except BrokenPipeError:
            pass

    threads = [threading.Thread(target=errors), threading.Thread(target=feed)]
    for th in threads:
        th.start()
    try:
        i, cycle = 0, 0
        while live or i < 30*FPS:
            t = i/FPS
            if cycle_s and int(t//cycle_s) != cycle:
                cycle = int(t//cycle_s)
                tree.reset()
            local = t % cycle_s if cycle_s else t
            im = background.copy()
            tree.paint(im, .06 + min(1, local/grow_s)*1.0, t)
            text(ImageDraw.Draw(im), (50, 372), PROMPTS[int(t//10) % len(PROMPTS)], 20, CREAM, serif=True)
            proc.stdin.write(im.tobytes())
            i += 1
    except BrokenPipeError:
        pass
    finally:
        try:
            proc.stdin.close()
        except BrokenPipeError:
            pass
        code = proc.wait()
        for th in threads:
            th.join()
        if code or live:
            sys.exit(1)


if __name__ == '__main__':
    if sys.argv[1:] == ['--poster']:
        poster()
    elif sys.argv[1:] in ([], ['--live']):
        render(bool(sys.argv[1:]))
    else:
        sys.exit(__doc__)
