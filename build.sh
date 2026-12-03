#!/bin/sh
name="tool-trims-mod-compat"
version="$1"
set -e

if [ -z "$version" ]; then
    echo "Usage: ./build.sh [version]" >&2
    exit 1
fi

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

