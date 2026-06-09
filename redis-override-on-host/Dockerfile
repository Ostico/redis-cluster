FROM alpine:latest
VOLUME /mnt

COPY overrides.sh /tmp/overrides.sh
RUN chmod +x /tmp/overrides.sh
RUN /tmp/overrides.sh

CMD [ "/tmp/overrides.sh" ]