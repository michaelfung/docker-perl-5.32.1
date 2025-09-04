##### build base #####
FROM perl:5.32.1-slim-bullseye AS builder

ARG CPANM_OPTS=""
ARG LIBS="libev4"

ENV DEBIAN_FRONTEND=noninteractive

COPY 01_nodoc /etc/dpkg/dpkg.cfg.d/01_nodoc

RUN apt-get update && apt-get install -y git curl build-essential ca-certificates \
  && apt-get install -y pkg-config less \
  && apt-get install -y ${LIBS} \
  && apt-get install -y libev-dev libffi-dev \
  && apt-get install -y libzmq3-dev \
  && apt-get install -y openssl libssl-dev libnss3-dev \
  && apt-get install -y libsqlite3-dev \
  && apt-get install -y libyaml-dev \
  && apt-get install -y libuv1-dev \
  && apt-get install -y zlib1g-dev \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/* # cleanup to save space

#### perl packagers
RUN cpanm ${CPANM_OPTS} PAR::Packer

# Credit: https://github.com/evanj/pprofweb/blob/master/Dockerfile
#### store libraries for copy to distroless image
RUN cd /tmp \
    && apt-get update && apt-get download ${LIBS} \
    && mkdir /dpkg \
    && for deb in *.deb; do dpkg --extract $deb /dpkg || exit 10; done \
    && rm -f /tmp/*.deb && rm -f /dpkg/usr/share/doc \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* # cleanup to save space

CMD ["/bin/bash"]
