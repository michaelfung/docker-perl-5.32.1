FROM perl-builder-5.32.1 AS build-env
ARG script=""
ARG CPANM_OPTS=""

COPY $script /tmp

# Install required modules and packege the script
WORKDIR /app
COPY cpanfile .

RUN set -eux; \
    s="${script}"; \
    local_script="/tmp/${s##*/}"; \
    if ! [ -f "$local_script" ]; then \
        echo 'Build arg 'script" is required. It is the relative path to the script."; \
        exit 1; \
    fi;

# install required modules
RUN cpanm ${CPANM_OPTS} --installdeps .

RUN set -eux; \
    s="${script}"; \
    local_script="/tmp/${s##*/}"; \
    pp --compile -o exe "$local_script";

# distroless base images (c) GoogleContainerTools
# Debug: Uncomment to have an image with busybox added
FROM gcr.io/distroless/base-debian11:debug

#FROM gcr.io/distroless/base-debian11

# Needed for PAR::Packer to work
WORKDIR /lib/x86_64-linux-gnu
COPY --from=build-env /lib/x86_64-linux-gnu/libcrypt.so.1 .
COPY --from=build-env /lib/x86_64-linux-gnu/libz.so.1 .

COPY --from=build-env /tmp/par-* /tmp

# Perl script packed as an executable
WORKDIR /app
COPY --from=build-env /app/exe ./

WORKDIR /workdir
ENV PERL5DIR="/usr/local/share/perl"
ENTRYPOINT [ "/app/exe" ]
