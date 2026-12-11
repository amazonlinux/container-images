FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2023-container-2023.12.20261211.0-arm64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2023/2023.12.20261211.0/al2023-container-2023.12.20261211.0-arm64.tar.xz") \
  && echo '3b348e483f597d1c062273917b4fc5ddf132557aff5de49ee362d13d5f70849e  al2023-container-2023.12.20261211.0-arm64.tar.xz' >> /tmp/al2023-container-2023.12.20261211.0-arm64.tar.xz.sha256 \
  && cat /tmp/al2023-container-2023.12.20261211.0-arm64.tar.xz.sha256 \
  && sha256sum -c /tmp/al2023-container-2023.12.20261211.0-arm64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
