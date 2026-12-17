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
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    # decompresses using gzip
    gunzip -d "$ARCHIVE"
    echo "decompressed file with gzip"

elif [[ "$ARCHIVE" == *.xz ]]; then
    # decompresses using xz
    unxz "$ARCHIVE"
    echo "decompressed file with xz"

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # decompresses using bzip2
    bunzip2 "$ARCHIVE"
    echo "decompressed file with bzip2"

elif [[ "$ARCHIVE" == *.zip ]]; then
    # decompresses using zip
    unzip "$ARCHIVE"
    echo "decompressed file with zip"

elif [[ "$ARCHIVE" == *.tar ]]; then
    # extract archive using tar
    tar -xvf "$ARCHIVE"
    echo "decompressed file with tar"

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# compute md5 hash of the extracted file and compare it to the hash file
md5sum "$FILE" > "$FILE.md5"

if cmp -s "$FILE.md5" "$HASH"; then
    echo "hashes match"
else 
    echo "hashes do not match"
fi