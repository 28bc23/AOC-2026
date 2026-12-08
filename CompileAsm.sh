#!/bin/bash

OUTPUT="./obj/x64/"

FILES=$(find ./AOC-2026/src/ -name "*.asm" -type f)

for FILE in $FILES; do
  FILENAME=$(basename -- $FILE)
  BASENAME="${FILENAME%.*}"
  echo "Compiling $FILENAME"
  nasm -f win64 $FILE -o "$OUTPUT$BASENAME.o" 
done

