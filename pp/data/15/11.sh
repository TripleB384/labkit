S_TITLE='Jordan needs data that survives restarts. Show him a volume.'
S_CMD='podman volume create pooldata
podman run --rm -v pooldata:/data docker.io/library/alpine sh -c '\''echo saved > /data/f.txt'\''
podman run --rm -v pooldata:/data docker.io/library/alpine cat /data/f.txt
podman volume inspect pooldata --format '\''{{.Mountpoint}}'\'''
S_WHY='Containers are disposable. Volumes are where data survives.'
S_DOES='Makes a volume, writes a file to it from one container, reads it from a NEW container, and shows where it lives on the host.'
S_PARTS='podman	Container engine (works like docker)
volume	manage volumes
create	create
run	create and start a new container
--rm	delete the container when it exits
-v pooldata:/data	mount a volume: volume:/path inside
docker.io/library/alpine	the image to run
sh	Run a shell
-c	run this command string
cat	Print a file'\''s contents
inspect	show a container'\''s or image'\''s full details
--format '\''{{.Mountpoint}}'\''	pick exactly which fields to print'
S_EXPECT='saved  (the first container is gone, the data isn'\''t)
The path on the host where it'\''s stored.'
S_CHECK='podman volume exists pooldata'
