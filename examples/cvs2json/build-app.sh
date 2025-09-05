#!/bin/bash

docker build \
  --build-arg CPANM_OPTS="-M http://main-pc.lan:8302" \
  --build-arg script=app/csv2json.pl \
  --target app \
  -t distroless-csv2json .
