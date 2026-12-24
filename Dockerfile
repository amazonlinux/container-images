FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "amzn2-container-raw-2.0.20261223.0-x86_64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/amzn2/2.0.20261223.0/amzn2-container-raw-2.0.20261223.0-x86_64.tar.xz") \
  && echo '012d0051579d5a3eb6e7e4d417da95e7d40f2e194160f71e83a1ea024082cf77  amzn2-container-raw-2.0.20261223.0-x86_64.tar.xz' >> /tmp/amzn2-container-raw-2.0.20261223.0-x86_64.tar.xz.sha256 \
  && cat /tmp/amzn2-container-raw-2.0.20261223.0-x86_64.tar.xz.sha256 \
  && sha256sum -c /tmp/amzn2-container-raw-2.0.20261223.0-x86_64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
