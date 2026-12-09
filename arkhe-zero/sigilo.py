import pathlib
LT = chr(60)
GT = chr(62)
Q = chr(34)
a = []
a.append(LT + 'svg width=' + Q + '600' + Q + ' height=' + Q + '600' + Q + GT)
a.append(LT + 'rect width=' + Q + '600' + Q + ' height=' + Q + '600' + Q + ' fill=' + Q + 'black' + Q + ' /' + GT)
a.append(LT + 'circle cx=' + Q + '300' + Q + ' cy=' + Q + '300' + Q + ' r=' + Q + '220' + Q + ' fill=' + Q + 'none' + Q + ' stroke=' + Q + 'gold' + Q + ' /' + GT)
a.append(LT + 'text x=' + Q + '300' + Q + ' y=' + Q + '280' + Q + ' fill=' + Q + 'gold' + Q + ' text-anchor=' + Q + 'middle' + Q + GT + 'KRONOS' + LT + '/text' + GT)
a.append(LT + 'text x=' + Q + '300' + Q + ' y=' + Q + '320' + Q + ' fill=' + Q + 'white' + Q + ' text-anchor=' + Q + 'middle' + Q + GT + '51 / 49' + LT + '/text' + GT)
a.append(LT + '/svg' + GT)
pathlib.Path('arkhe-zero-sigilo.svg').write_text(chr(10).join(a))
print('sigilo listo')
