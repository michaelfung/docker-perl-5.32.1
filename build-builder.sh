#!/bin/bash

set -e

docker build -f Dockerfile.builder \
  --build-arg CPANM_OPTS="-M http://main-pc.lan:8302" \
  --target builder -t perl-builder-5.32.1 .

docker image tag perl-builder-5.32.1:latest ghcr.io/michaelfung/perl-builder-5.32.1:latest
