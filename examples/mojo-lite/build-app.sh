#!/bin/bash

LIBS=" \
  libev4 \
  libffi7 \
  libzmq5 \
  libssl1.1 \
  libnss3 \
  libsqlite3-0 \
  libyaml-0-2 \
  libuv1"

docker build \
  --build-arg LIBS="${LIBS}" \
  --build-arg CPANM_OPTS="-M http://main-pc.lan:8302" \
  --build-arg script=app/mojo-lite.pl \
  --target app \
  -t distroless-mojolite .