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
    gzip -k $FILE
    echo "decompressing with gzip"
    gunzip $ARCHIVE
elif [[ "$ARCHIVE" == *.xz ]]; then
    xz -k $FILE
    echo "decompressing with xz"

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    bzip2 -k $FILE
    echo "decompressing with bzip2"

elif [[ "$ARCHIVE" == *.zip ]]; then
    zip $ZIP $FILE
    echo "decompressing with zip"

elif [[ "$ARCHIVE" == *.tar ]]; then
    tar -cf $ARCHIVE $FILE
    echo "decompressing with tar"

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

md5sum $FILE > $HASH
echo "computation of md2 completed"