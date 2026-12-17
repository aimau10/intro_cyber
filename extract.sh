#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    #exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
gunzip -k $ARCHIVE
    echo "decompressing with gzip"
    gunzip $ARCHIVE
elif [[ "$ARCHIVE" == *.xz ]]; then
    unxz -k $ARCHIVE
    echo "decompressing with xz"

elif [[ "$ARCHIVE" == *.bz2 ]]; then
   bunzip2 -k $ARCHIVE
    echo "decompressing with bzip2"

elif [[ "$ARCHIVE" == *.zip ]]; then
    unzip $ARCHIVE
    echo "decompressing with zip"

elif [[ "$ARCHIVE" == *.tar ]]; then
   tar -xf $ARCHIVE
    echo "decompressing with tar"

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

echo "checking md5 hash"
md5sum -c "$HASH"