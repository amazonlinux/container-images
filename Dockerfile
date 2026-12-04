FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2023-container-2023.12.20261204.0-arm64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2023/2023.12.20261204.0/al2023-container-2023.12.20261204.0-arm64.tar.xz") \
  && echo 'ca15826d10f2ab0b9b5ccdda3978d9939cbc4f6ae5fcc74895becf65e6768cef  al2023-container-2023.12.20261204.0-arm64.tar.xz' >> /tmp/al2023-container-2023.12.20261204.0-arm64.tar.xz.sha256 \
  && cat /tmp/al2023-container-2023.12.20261204.0-arm64.tar.xz.sha256 \
  && sha256sum -c /tmp/al2023-container-2023.12.20261204.0-arm64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
