#!/bin/bash

OUTPUTOBJ="./obj/x64/"
OUTPUTBIN="./Debug/"

mkdir -p "$OUTPUTBIN" "$OUTPUTOBJ"
rm -f "${OUTPUTOBJ}"*.o

FILESASM=$(find ./AOC-2026/ -name "*.asm" -type f)
FILESC=$(find ./AOC-2026/ -name "*.c" -type f)

for FILE in $FILESASM; do
  FILENAME=$(basename -- $FILE)
  BASENAME="${FILENAME%.*}"
  echo "Compiling $FILENAME"
  nasm -f win64 $FILE -o "$OUTPUTOBJ$BASENAME.o" 
done

for FILE in $FILESC; do
  FILENAME=$(basename -- $FILE)
  BASENAME="${FILENAME%.*}"
  echo "Compiling $FILENAME"
  x86_64-w64-mingw32-gcc -c $FILE -o "$OUTPUTOBJ$BASENAME.o"
done

x86_64-w64-mingw32-gcc "${OUTPUTOBJ}"*.o -o "${OUTPUTBIN}AOC-2026.exe" -lkernel32
