# **** WARNING ****
# THIS PERMANENTLY PERFORM CHANGES IN THE HOST.

Redis needs some changes in memory management and in how kernel works

This container run in privileged mode

Containers have some kernel and vm files which are in READ-ONLY mode and they are symlinked 1:1 with the host

To change those files inside the containers we must change the host ones. This will reflect in an immediate change on the containers files.

##### @see ./docker/redis-override-on-host/overrides.sh
##### @see https://redis.io/topics/latency
##### @see https://redis.io/topics/faq#background-saving-fails-with-a-fork-error-under-linux-even-if-i-have-a-lot-of-free-ram
##### @see https://github.com/docker-library/redis/issues/19
##### @see https://github.com/docker-library/redis/issues/35
##### @see https://github.com/docker-library/redis/issues/55

## Changed HOST files:
 - /sys/kernel/mm/transparent_hugepage/enabled
 - /proc/sys/vm/overcommit_memory

 
### Why do this in a container?

I'm a big fan of a container's ability to serve as documentation for any special changes that need to happen on the host for a container to run right.  
