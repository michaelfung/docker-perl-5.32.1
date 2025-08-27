## Build minimal Perl run-time images with distroless base image

The distroless base image to be used: **gcr.io/distroless/base-debian11**


### Build base

First we need a builder environment with same OS version as the distroless
base image.

Example:

    docker build -f Dockerfile.builder -t perl-builder .

Or run the `build-builder` script for latest updates.

