import base64, glob, io
from PIL import Image
for f in sorted(glob.glob("shots/*.png")):
    im = Image.open(f).convert("RGB"); im.thumbnail((1000, 1000))
    b = io.BytesIO(); im.save(b, "JPEG", quality=60)
    s = base64.b64encode(b.getvalue()).decode()
    for i in range(0, len(s), 2000): print("PIC", f[6:8], s[i:i+2000])
