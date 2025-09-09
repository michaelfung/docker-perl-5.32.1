## Build minimal Perl Application run-time images with distroless base image

The distroless base image to be used: **gcr.io/distroless/base-debian11**


### Build the builder image

First we need a builder environment with same OS version as the distroless
base image. Run the `build-builder.sh` script to make the builder image.

