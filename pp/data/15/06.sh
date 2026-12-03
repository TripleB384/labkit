S_TITLE='Jump inside the container, look around, and get back out.'
S_CMD='podman exec -it web sh
ps
exit'
S_WHY='-it gives you an interactive terminal inside the container.'
S_DOES='Opens a shell inside web, lists its processes, and exits back to the host.'
S_PARTS='podman	Container engine (works like docker)
exec	run a command inside a running container
-it	interactive terminal
web	the container to run it in
sh	Run a shell
ps	List processes
exit	Leave this shell'
S_EXPECT='A / # prompt. ps shows only nginx processes. exit returns you to the host.'
S_CHECK=''
