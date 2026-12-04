FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2027-preview-container-2027.0.20261204.0-x86_64.docker.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2027/2027.0.20261204.0/al2027-preview-container-2027.0.20261204.0-x86_64.docker.tar.xz") \
  && echo 'ea11b63cf5b4d378d03a6c9314561a923b7f8113a5f605c10cd9d424c5fd26a4  al2027-preview-container-2027.0.20261204.0-x86_64.docker.tar.xz' >> /tmp/al2027-preview-container-2027.0.20261204.0-x86_64.docker.tar.xz.sha256 \
  && cat /tmp/al2027-preview-container-2027.0.20261204.0-x86_64.docker.tar.xz.sha256 \
  && sha256sum -c /tmp/al2027-preview-container-2027.0.20261204.0-x86_64.docker.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
