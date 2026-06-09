FROM redis
COPY data /

RUN sed -i 's/# replicaof <masterip> <masterport>/replicaof redis_master 6379/' /usr/local/etc/redis/redis.conf

CMD [ "redis-server", "/usr/local/etc/redis/redis.conf" ]