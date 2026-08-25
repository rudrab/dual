#!/usr/bin/env python3
import os
import shutil
import fileinput
import re
from tempfile import mkstemp

def sed(pattern, replace, source, dest=None, count=0):
    """Reads a source file and writes the destination file.

    In each line, replaces pattern with replace.

    Args:
        pattern (str): pattern to match (can be re.pattern)
        replace (str): replacement str
        source  (str): input filename
        count (int): number of occurrences to replace
        dest (str):   destination filename, if not given, source will be over written.
    """

    fin = open(source, 'r')
    num_replaced = count

    if dest:
        fout = open(dest, 'w')
    else:
        fd, name = mkstemp()
        fout = open(name, 'w')

    for line in fin:
        out = re.sub(pattern, replace, line)
        fout.write(out)

        if out != line:
            num_replaced += 1
        if count and num_replaced > count:
            break
    try:
        fout.writelines(fin.readlines())
    except Exception as E:
        raise E

    fin.close()
    fout.close()

    if not dest:
        shutil.move(name, source)



srcf = "places_sapphire"
destf = ["places_emerald", "places_garnet", "places_ruby", "places_turquoise" ]
src_col =["4f8ef1", "0f52ba"]
dest_col = [["50c878", "11a443"], ["e65b00", "b52c08"], ["b81d28", "800e19ff"], ["2ccaff","218dd7"]]

for indx, dests in enumerate(destf):
  files = [f for f in os.listdir(srcf) if os.path.isfile(f)]
  cont = os.listdir(srcf)
  print(cont)
  for items in cont:
    itemsp=os.path.join(srcf, items)
    if os.path.isfile(itemsp):
      print(itemsp)
      shutil.copy2(itemsp, destf[indx])

  os.chdir(destf[indx])
  files = os.listdir(".")
  for f in files:
    if os.path.isfile(f):
      if f.startswith("folder"):
        print(f)
        sed(src_col[0], dest_col[indx][0], f)
        sed(src_col[1], dest_col[indx][1], f)
  os.chdir("../")
