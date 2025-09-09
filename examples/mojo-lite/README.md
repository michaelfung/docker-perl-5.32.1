## Example to build a slim Mojolicious App image

Run the `build-app.sh` script to build the image.

The resulting image is less than 35MB when using **gcr.io/distroless/base-debian11** as the base.

### Test run:

docker run --rm --network=host --name mojo-lite-test mojo-lite /app/exe --addr 0.0.0.0 --port 3002
