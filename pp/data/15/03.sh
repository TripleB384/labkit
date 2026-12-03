S_TITLE='Run a throwaway container. Jordan asks: "Is it a VM?" Prove it shares our kernel.'
S_CMD='podman run --rm docker.io/library/alpine cat /etc/os-release
uname -r
podman run --rm docker.io/library/alpine uname -r'
S_WHY='This proves a container is NOT a VM: it uses the host'\''s kernel.'
S_DOES='Runs a throwaway alpine container to print its OS name, then compares the kernel version inside and outside.'
S_PARTS='podman	Container engine (works like docker)
run	create and start a new container
--rm	delete the container when it exits
docker.io/library/alpine	the image to run
cat	Print a file'\''s contents
uname	System info
-r	kernel version'
S_EXPECT='NAME="Alpine Linux" ...
The same kernel version both times.'
S_CHECK=''
