#!/usr/bin/env sh
set -eu

image='iib0011/omni-tools:0.7.0@sha256:85f0e052a97326396c753e39de0ef74631c0783999ccca81ebc36262903ec9fa'
output_dir="${1:-./site}"

mkdir -p -- "$output_dir"
if [ -n "$(ls -A -- "$output_dir")" ]; then
    printf '%s\n' "Export directory must be empty: $output_dir" >&2
    exit 1
fi

container_id=$(docker create "$image")
trap 'docker rm "$container_id" >/dev/null' EXIT
docker cp "$container_id:/usr/share/nginx/html/." "$output_dir/"
test -f "$output_dir/index.html"
