##### build base #####
FROM perl:5.32.1-slim-bullseye AS builder

ARG CPANM_OPTS=""

ENV DEBIAN_FRONTEND=noninteractive

COPY 01_nodoc /etc/dpkg/dpkg.cfg.d/01_nodoc

RUN apt-get update && apt-get install -y git curl build-essential ca-certificates \
  && apt-get install -y pkg-config less \
  && apt-get install -y libev4 libev-dev libffi7 libffi-dev \
  && apt-get install -y libzmq5 libzmq3-dev \
  && apt-get install -y openssl libssl1.1 libssl-dev libnss3 libnss3-dev \
  && apt-get install -y zlib1g zlib1g-dev && apt-get clean \
  && rm -rf /var/lib/apt/lists/* # cleanup to save space

##### additional libraries #####
RUN apt-get update \
  && apt-get -y install libsqlite3-0 libsqlite3-dev \
  && apt-get -y install libyaml-0-2 libyaml-dev \
  && apt-get -y install libuv1 libuv1-dev \
  && apt-get clean && rm -rf /var/lib/apt/lists/* # cleanup to save space

#### perl packagers
RUN cpanm ${CPANM_OPTS} PAR::Packer

CMD ["/bin/bash"]
