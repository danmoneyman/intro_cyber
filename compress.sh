#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# computes md5 hash
md5sum "$FILE" > "$HASH"
echo "Stored file in $hash"

if [[ "$COMPRESSION" == GZIP ]]; then
    # compressing the file with gzip
    gzip "$FILE"
    echo "compressed file with gzip"

elif [[ "$COMPRESSION" == XZ ]]; then
    # compressed the file using xz
    xz "$FILE"
    echo "compressed with xz"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # compresses file with bzip2
    bzip2 "$FILE"
    echo "compressed with bzip2"

elif [[ "$COMPRESSION" == ZIP ]]; then
    # compressing file with zip
    zip "$ZIP" "$FILE"
    echo "compressed file to zip"

elif [[ "$COMPRESSION" == TAR ]]; then
    # compresses file using tar.
    tar -czvf "$ARCHIVE" "$FILE"
    echo "compressed file to archive."

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi