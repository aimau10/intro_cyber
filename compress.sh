#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

# Check if the file exists
if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# Compute the MD5 hash and save it
md5sum "$FILE" > "$HASH"
echo "MD5 hash computed successfully"

if [[ "$COMPRESSION" == GZIP ]]; then
    echo "compressing with gzip"
    gzip -k "$FILE"

elif [[ "$COMPRESSION" == XZ ]]; then
    echo "compressing with xz"
    xz -k "$FILE"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    echo "compressing with bzip2"
    bzip2 -k "$FILE"

elif [[ "$COMPRESSION" == ZIP ]]; then
    echo "compressing with zip"
    zip "$ZIP" "$FILE"

elif [[ "$COMPRESSION" == TAR ]]; then
    echo "compressing with tar"
    tar -cf "$ARCHIVE" "$FILE"

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi