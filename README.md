# Perl 5.32.1 Env

Build perl 5.32.1 for development and runtime.

It includes mostly used libraries and modules.

## Perl Language Server

This perl module is for VS Code.

### Usage Example

You want to develop a containerized app **apns-http2**.

You create the container for the develop environment with vscode
using these settings in `.devcontainer/devcontainer.json`:

```
{
    "name": "apns-http2-devel",
    "image": "michaelfung/perl-devel:5.32.1",
    "customizations": {
        "vscode": {
            "extensions": [
                "richterger.perl"
            ]
        }
    },
    "runArgs": ["--name", "apns-http2-devel"],
    "forwardPorts": [
        8107,
        13603
    ],
    "mounts": [
        "source=/home/mike/projects/skyhm-apns-http2,target=/app,type=bind"
    ],

      "features": {
        "ghcr.io/devcontainers/features/docker-outside-of-docker:1": {
          "version": "latest"
        }
      }
}

```

And these settings in `.vscode/settings.json`:

```
        "perl.perlInc": [
        "/app/local/lib/perl5",
        "/app/lib",
    ],

    "perl.containerCmd": "docker",
    "perl.containerMode": "exec",
    "perl.containerName": "apns-http2-devel",

```
