FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2027-preview-container-2027.0.20261204.0-arm64.docker.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2027/2027.0.20261204.0/al2027-preview-container-2027.0.20261204.0-arm64.docker.tar.xz") \
  && echo '82530984917ee6e51ef986da4b115bb7c17de4d586482dab9ed3b1ccd8a148ef  al2027-preview-container-2027.0.20261204.0-arm64.docker.tar.xz' >> /tmp/al2027-preview-container-2027.0.20261204.0-arm64.docker.tar.xz.sha256 \
  && cat /tmp/al2027-preview-container-2027.0.20261204.0-arm64.docker.tar.xz.sha256 \
  && sha256sum -c /tmp/al2027-preview-container-2027.0.20261204.0-arm64.docker.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
