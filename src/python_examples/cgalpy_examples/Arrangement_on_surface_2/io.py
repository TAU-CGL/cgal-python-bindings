#!/usr/bin/python
# Author(s): Utkarsh Khajuria <utkarshkhajuria55@gmail.com>


import os
import sys
import importlib
import tempfile
from construct_segment_arrangement import *
from arr_print import *

if len(sys.argv) < 2: lib = 'CGALPY'
else: lib = sys.argv[1]

CGALPY = importlib.import_module(lib)
Aos2 = CGALPY.Aos2
Arrangement = Aos2.Arrangement_2

# Construct the arrangement.
arr1 = Arrangement()
construct_segment_arrangement(Aos2, arr1)
print("Writing")
print_arrangement_size(arr1)

# Write the arrangement to a file.
with tempfile.TemporaryFile(mode="w+", encoding="utf-8") as stream:
  stream.write(str(arr1))
  stream.seek(0)
  arr2 = Arrangement(stream.read())

print("Reading")
print_arrangement_size(arr2)
