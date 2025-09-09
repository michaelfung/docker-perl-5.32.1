# Credit: https://github.com/evanj/pprofweb/blob/master/Dockerfile
# Credit: https://github.com/retcheverry/distroless-perl

FROM perl-builder-5.32.1 AS build-env
ARG script=""
ARG CPANM_OPTS=""
ARG LIBS="libcrypt1 zlib1g"

#### prepare library files for copy to distroless image
RUN cd /tmp \
    && apt-get update && apt-get download ${LIBS} \
    && mkdir /dpkg \
    && for deb in *.deb; do dpkg --extract $deb /dpkg || exit 10; done \
    && rm -f /tmp/*.deb && rm -rf /dpkg/usr/share/doc

# Install required modules and packege the script
COPY $script /tmp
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

# Allow shell access for debug:
#FROM gcr.io/distroless/base-debian11:debug AS app
# or, for production:
FROM gcr.io/distroless/base-debian11 AS app

# Copy libraries
COPY --from=build-env /dpkg /

# Perl script packed as an executable
WORKDIR /app
COPY --from=build-env /app/exe .
#COPY --from=build-env /tmp/par-* /tmp

WORKDIR /workdir
ENV PERL5DIR="/usr/local/share/perl"
ENTRYPOINT [ "/app/exe" ]
