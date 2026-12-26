# Original synthesized audio, not samples of real instruments. 16-bar loops, no clipping.
from pathlib import Path
import numpy as np, wave
audio=Path(__file__).resolve().parents[1]/'assets/audio'; sr=22050; rng=np.random.default_rng(938)
def write(name,y):
 y=np.asarray(y); y=y/max(1.,np.max(abs(y))/.86); y=(np.clip(y,-1,1)*32767).astype('<i2');
 with wave.open(str(audio/(name+'.wav')),'wb') as w: w.setnchannels(1);w.setsampwidth(2);w.setframerate(sr);w.writeframes(y.tobytes())
def music(name,bpm,notes,rootnote,intensity):
 beat=60/bpm; length=int(sr*beat*32); mix=np.zeros(length)
 def add(start,s):
  inds=(int(start*sr)+np.arange(len(s)))%length; np.add.at(mix,inds,s)
 for i,n in enumerate(notes* (32//len(notes))):
  t=np.arange(int(sr*beat*1.3))/sr; f=440*2**((n-69)/12); env=(1-np.exp(-t*100))*np.exp(-t*4.8); tone=sum(np.sin(2*np.pi*f*h*t+0.025*np.sin(2*np.pi*4*t))*a for h,a in [(1,1),(2,.35),(3,.18),(5,.07)]); add(i*beat,.14*env*tone)
 for i in range(0,32,4):
  t=np.arange(int(sr*beat*4))/sr; f=440*2**((rootnote-69)/12); env=np.sin(np.pi*np.arange(len(t))/len(t))**.8; add(i*beat,.07*env*(np.sin(2*np.pi*f*t)+.35*np.sin(2*np.pi*f*1.5*t)))
 for i in range(32):
  if i%2==0 or intensity>.8:
   t=np.arange(int(sr*.35))/sr; drum=np.sin(2*np.pi*(65*t+40*(1-np.exp(-t*16))/16))*np.exp(-t*11); add(i*beat,.18*intensity*drum)
  if i%4==2:
   t=np.arange(int(sr*.20))/sr; add(i*beat,.035*intensity*rng.normal(0,1,len(t))*np.exp(-t*23))
 write(name,mix)
music('music_intro',76,[62,65,67,69,67,65,62,60],50,.35)
music('music_battle',110,[62,62,65,67,69,67,65,60],50,.8)
music('music_boss',132,[50,57,60,62,65,62,60,57],38,1.)
music('music_victory',88,[62,65,69,72,74,72,69,65],50,.4)
for name,dur,freq in [('parry',.28,880),('dash',.22,130),('jump',.18,260),('land',.2,70),('warning',.28,110),('ui',.12,520),('break',.32,90),('combo',.24,380)]:
 t=np.arange(int(sr*dur))/sr; env=(1-np.exp(-t*180))*np.exp(-t*13); y=.38*np.sin(2*np.pi*(freq*t+freq*.25*t*t))*env+.08*rng.normal(0,1,len(t))*env; write(name,y)
print('Generated audio in',audio)
