#!/bin/bash

docker build -f Dockerfile.builder \
  --build-arg CPANM_OPTS="-M http://main-pc.lan:8302" \
  --target builder -t perl-builder-5.32.1 .
