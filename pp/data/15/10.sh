S_TITLE='Pass the shop name in as a setting (environment variable).'
S_CMD='podman run --rm -e SHOP=PoolPros docker.io/library/alpine sh -c '\''echo Hello from $SHOP'\'''
S_WHY='Environment variables are how you configure a container without rebuilding it.'
S_DOES='Runs alpine with SHOP set, and the shell inside prints it.'
S_PARTS='podman	Container engine (works like docker)
run	create and start a new container
--rm	delete the container when it exits
-e SHOP=PoolPros	set an environment variable
docker.io/library/alpine	the image to run
sh	Run a shell
-c	run this command string'
S_EXPECT='Hello from PoolPros'
S_CHECK=''
