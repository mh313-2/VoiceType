import struct,zlib,pathlib,math
def chunk(t,d):return struct.pack('>I',len(d))+t+d+struct.pack('>I',zlib.crc32(t+d)&0xffffffff)
n=512;rows=[]
for y in range(n):
 row=bytearray()
 for x in range(n):
  dx=max(0,96-x,x-415);dy=max(0,96-y,y-415)
  alpha=255 if dx*dx+dy*dy<=96*96 else 0
  color=(int(67-38*y/n),int(182-57*y/n),int(244-19*y/n),alpha)
  for i,h in enumerate([92,172,250,172,92]):
   cx=128+64*i;d=max(0,abs(y-256)-(h/2-15));a=abs(x-cx)
   if a*a+d*d<=15*15:color=(255,255,255,255)
  row.extend(color)
 rows.append(b'\0'+row)
pathlib.Path('icon.png').write_bytes(b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',n,n,8,6,0,0,0))+chunk(b'IDAT',zlib.compress(b''.join(rows)))+chunk(b'IEND',b''))
