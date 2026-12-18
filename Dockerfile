FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "amzn2-container-raw-2.0.20261218.0-x86_64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/amzn2/2.0.20261218.0/amzn2-container-raw-2.0.20261218.0-x86_64.tar.xz") \
  && echo '5b3ee10c1f3e5cb9410d99f6018b2f4ac91180fe0f65c57ccf02e7900a58f069  amzn2-container-raw-2.0.20261218.0-x86_64.tar.xz' >> /tmp/amzn2-container-raw-2.0.20261218.0-x86_64.tar.xz.sha256 \
  && cat /tmp/amzn2-container-raw-2.0.20261218.0-x86_64.tar.xz.sha256 \
  && sha256sum -c /tmp/amzn2-container-raw-2.0.20261218.0-x86_64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
