FROM redis
COPY data /

ARG SENTINEL_PORT
RUN echo "port ${SENTINEL_PORT}" >> /usr/local/etc/redis-sentinel/sentinel.conf

CMD [ "redis-sentinel", "/usr/local/etc/redis-sentinel/sentinel.conf" ]