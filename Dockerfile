FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2027-preview-container-2027.0.20261218.3-arm64.docker.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2027/2027.0.20261218.3/al2027-preview-container-2027.0.20261218.3-arm64.docker.tar.xz") \
  && echo '450ee591a0bab942b0edbfded35228aad65759465fc44603ec44a4cf2b7af2b9  al2027-preview-container-2027.0.20261218.3-arm64.docker.tar.xz' >> /tmp/al2027-preview-container-2027.0.20261218.3-arm64.docker.tar.xz.sha256 \
  && cat /tmp/al2027-preview-container-2027.0.20261218.3-arm64.docker.tar.xz.sha256 \
  && sha256sum -c /tmp/al2027-preview-container-2027.0.20261218.3-arm64.docker.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
