FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2027-preview-container-2027.0.20261218.3-x86_64.docker.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2027/2027.0.20261218.3/al2027-preview-container-2027.0.20261218.3-x86_64.docker.tar.xz") \
  && echo '47391e351e4819df53a34b6d69115ebf12e0f8b4d743b0aafcb9d6fe8d1bbce5  al2027-preview-container-2027.0.20261218.3-x86_64.docker.tar.xz' >> /tmp/al2027-preview-container-2027.0.20261218.3-x86_64.docker.tar.xz.sha256 \
  && cat /tmp/al2027-preview-container-2027.0.20261218.3-x86_64.docker.tar.xz.sha256 \
  && sha256sum -c /tmp/al2027-preview-container-2027.0.20261218.3-x86_64.docker.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
