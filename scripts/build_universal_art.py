import sys
from pathlib import Path
from PIL import Image, ImageDraw
sd = Path(sys.argv[1] if len(sys.argv)>1 else "E:/")
wdir = sd/"Wallpapers"; wdir.mkdir(parents=True,exist_ok=True)
for name,w,h,c1,c2,acc in [("Handheld_640x480_Sunset.png",640,480,(43,16,85),(255,107,53),"#FFE8A3"),("Deck_Ally_1920x1080_Sunset.png",1920,1080,(43,16,85),(255,107,53),"#FFE8A3"),("Deck_Ally_1920x1080_Aqua.png",1920,1080,(8,20,26),(0,139,158),"#7CF7FF")]:
    im=Image.new("RGB",(w,h)); d=ImageDraw.Draw(im)
    for y in range(h): d.line([(0,y),(w,y)],fill=tuple(int(c1[i]+(c2[i]-c1[i])*y/h) for i in range(3)))
    d.rectangle([6,6,w-7,h-7],outline=acc,width=3); d.text((w//2-110,h//2),"RETRO & MODERN SUITE",fill=acc); im.save(wdir/name)
print("Generated 640x480 (Miyoo/Anbernic) & 1920x1080 (Steam Deck/ROG Ally/ES-DE) wallpapers!")
