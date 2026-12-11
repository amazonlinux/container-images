FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "amzn2-container-raw-2.0.20261211.0-arm64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/amzn2/2.0.20261211.0/amzn2-container-raw-2.0.20261211.0-arm64.tar.xz") \
  && echo '94c4ede102ce81ae35f641474103c37d66477c6fdb24d2278db17a9f1110288e  amzn2-container-raw-2.0.20261211.0-arm64.tar.xz' >> /tmp/amzn2-container-raw-2.0.20261211.0-arm64.tar.xz.sha256 \
  && cat /tmp/amzn2-container-raw-2.0.20261211.0-arm64.tar.xz.sha256 \
  && sha256sum -c /tmp/amzn2-container-raw-2.0.20261211.0-arm64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
