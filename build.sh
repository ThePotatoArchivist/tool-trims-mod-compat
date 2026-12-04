#!/bin/sh

name="tool-trims-mod-compat"
version="1.0.0"

set -e

if [ ! -d build ]; then mkdir build ; fi

pack() {
    type="$1"
    build="build/$name-$type-$version.zip"

    cd "$type"
    zip -FS -r "../$build" .

    cd ..
}

pack resourcepack
pack datapack

