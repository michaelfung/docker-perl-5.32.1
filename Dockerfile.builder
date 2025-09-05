##### build base #####
FROM perl:5.32.1-slim-bullseye AS builder

ARG CPANM_OPTS=""

ENV DEBIAN_FRONTEND=noninteractive

COPY 01_nodoc /etc/dpkg/dpkg.cfg.d/01_nodoc

RUN apt-get update && apt-get install -y git curl build-essential ca-certificates \
  && apt-get install -y pkg-config less \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/* # cleanup to save space

#### perl packagers
RUN cpanm ${CPANM_OPTS} PAR::Packer

CMD ["/bin/bash"]
