FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "amzn2-container-raw-2.0.20261223.0-arm64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/amzn2/2.0.20261223.0/amzn2-container-raw-2.0.20261223.0-arm64.tar.xz") \
  && echo 'a7e8df1ee68c2a06083e225f0052edb58b14d877ca00bcc475aef32d3f01a85a  amzn2-container-raw-2.0.20261223.0-arm64.tar.xz' >> /tmp/amzn2-container-raw-2.0.20261223.0-arm64.tar.xz.sha256 \
  && cat /tmp/amzn2-container-raw-2.0.20261223.0-arm64.tar.xz.sha256 \
  && sha256sum -c /tmp/amzn2-container-raw-2.0.20261223.0-arm64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
