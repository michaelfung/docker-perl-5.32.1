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

# Debug:
FROM gcr.io/distroless/base-debian11:debug
# or, for production:
#FROM gcr.io/distroless/base-debian11

# Copy libraries
COPY --from=build-env /dpkg /

# Perl script packed as an executable
WORKDIR /app
COPY --from=build-env /app/exe .
COPY --from=build-env /tmp/par-* /tmp

WORKDIR /workdir
ENV PERL5DIR="/usr/local/share/perl"
ENTRYPOINT [ "/app/exe" ]
