FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "amzn2-container-raw-2.0.20261204.0-arm64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/amzn2/2.0.20261204.0/amzn2-container-raw-2.0.20261204.0-arm64.tar.xz") \
  && echo '668c0b4713b2b78cd16a8d80fa457bdfafe17643302a87c2bacb8aea45f0f599  amzn2-container-raw-2.0.20261204.0-arm64.tar.xz' >> /tmp/amzn2-container-raw-2.0.20261204.0-arm64.tar.xz.sha256 \
  && cat /tmp/amzn2-container-raw-2.0.20261204.0-arm64.tar.xz.sha256 \
  && sha256sum -c /tmp/amzn2-container-raw-2.0.20261204.0-arm64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
