S_TITLE='Stop it, find it in the list of stopped containers, and start it again.'
S_CMD='podman stop web
podman ps
podman ps -a
podman start web'
S_WHY='Stopped containers still exist until you remove them. ps -a shows them.'
S_DOES='Stops web, shows it'\''s not running, finds it with -a, and starts it again.'
S_PARTS='podman	Container engine (works like docker)
stop	stop a container
ps	list running containers
-a	all (ps: include stopped; prune: all unused images)
start	start a stopped container'
S_EXPECT='ps is empty. ps -a shows web as Exited. Then it'\''s running again.'
S_CHECK='podman ps --format '\''{{.Names}}'\'' | grep -qx web'
