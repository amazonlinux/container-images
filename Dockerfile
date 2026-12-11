FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2023-container-2023.12.20261211.0-x86_64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2023/2023.12.20261211.0/al2023-container-2023.12.20261211.0-x86_64.tar.xz") \
  && echo 'da098ae2b0a22f3eeaa9f6e9c7b242928b1976de5f2bd1b85a9fd70b8647950b  al2023-container-2023.12.20261211.0-x86_64.tar.xz' >> /tmp/al2023-container-2023.12.20261211.0-x86_64.tar.xz.sha256 \
  && cat /tmp/al2023-container-2023.12.20261211.0-x86_64.tar.xz.sha256 \
  && sha256sum -c /tmp/al2023-container-2023.12.20261211.0-x86_64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
