FROM alpine:latest AS verify
RUN apk add --no-cache curl tar xz

RUN ROOTFS=$(curl -sfOJL -w "al2023-container-2023.12.20261218.1-x86_64.tar.xz" "https://amazon-linux-docker-sources.s3.amazonaws.com/al2023/2023.12.20261218.1/al2023-container-2023.12.20261218.1-x86_64.tar.xz") \
  && echo 'aa5cfa3982b51926ccd9b949981ed33ea0643cd08f164335fedbcca6ce225ff6  al2023-container-2023.12.20261218.1-x86_64.tar.xz' >> /tmp/al2023-container-2023.12.20261218.1-x86_64.tar.xz.sha256 \
  && cat /tmp/al2023-container-2023.12.20261218.1-x86_64.tar.xz.sha256 \
  && sha256sum -c /tmp/al2023-container-2023.12.20261218.1-x86_64.tar.xz.sha256 \
  && mkdir /rootfs \
  && tar -C /rootfs --extract --file "${ROOTFS}"

FROM scratch AS root
COPY --from=verify /rootfs/ /

CMD ["/bin/bash"]
