#!/bin/sh

name="tool-trims-mod-compat"
version="1.1.1"

set -e

if [ ! -d build ]; then mkdir build ; fi

pack() {
    dir="$1"
    type="$2"
    build="build/$name-$type-$version.zip"

    cd "$dir"
    zip -FS -r "../$build" .

    cd ..
}

pack resourcepack rp
pack datapack dp

