#!/bin/sh

name="tool-trims-mod-compat"
version="1.2.0"

set -e

if [ ! -d build ]; then mkdir build ; fi

pack() {
    dir="$1"
    suffix="$2"
    build="build/$name-$version-$suffix.zip"

    cd "$dir"
    zip -FS -r "../$build" .

    cd ..
}

pack resourcepack rp
pack datapack dp

