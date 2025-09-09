#!/bin/bash

# libcrypt1 and zlib1g are must have for PAR::Packer
#
LIBS=" \
  libcrypt1 \
  zlib1g \
  libev4 \
  libssl1.1 \
  libsqlite3-0 \
  libyaml-0-2 \
  libuv1"

docker build \
  --build-arg LIBS="${LIBS}" \
  --build-arg CPANM_OPTS="-M http://main-pc.lan:8302 --notest" \
  --target mojo-lite -t mojo-lite .
