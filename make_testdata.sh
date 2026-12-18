#!/bin/sh
set -eu
SIG='\023\067\300\336\023\067'
mkdir -p testdata/sub extra
if [ -f testdata/noaccess.bin ]; then chmod 600 testdata/noaccess.bin; fi
printf 'Hello, world!\n' > testdata/clean.txt
head -c 10000 /dev/urandom > testdata/random.bin
: > testdata/empty.bin
printf '\023\067\300\336\023' > testdata/partial.bin
printf "$SIG" > testdata/exact.bin
{ head -c 5000 /dev/zero; printf "$SIG"; head -c 100 /dev/zero; } > testdata/infected.bin
printf "xx\023\067$SIG" > testdata/tricky.bin
printf "$SIG" > testdata/noaccess.bin
chmod 000 testdata/noaccess.bin
printf "$SIG" > testdata/sub/hidden.bin
printf "$SIG$SIG--$SIG" > extra/multi.bin
echo "Test data created in ./testdata"
printf "\023\067\300\336$SIG" > extra/repeat.bin
