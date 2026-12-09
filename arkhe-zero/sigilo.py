import pathlib
a=[]
a.append([STRIPPED 32 bytes])
a.append('<rect width="600" height="600" fill="black"/>')
a.append('<circle cx="300" cy="300" r="220" fill="none" stroke="gold"/>')
a.append('<text x="300" y="280" fill="gold" text-anchor="middle">KRONOS</text>')
a.append('<text x="300" y="320" fill="white" text-anchor="middle">51 / 49</text>')
a.append('</svg>')
pathlib.Path('arkhe-zero-sigilo.svg').write_text('\n'.join(a))
print('sigilo listo')
