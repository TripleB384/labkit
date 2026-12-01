S_TITLE='Marcus explains why we never use --privileged unless we must. See what it unlocks.'
S_CMD='podman run --rm docker.io/library/alpine mount -t tmpfs none /mnt
podman run --rm --privileged docker.io/library/alpine sh -c '\''mount -t tmpfs none /mnt && echo MOUNTED'\'''
S_WHY='--privileged removes most of the walls between container and host. That'\''s a big security risk.'
S_DOES='Tries a mount in a normal container (denied), then in a privileged one (allowed).'
S_PARTS='podman	Container engine (works like docker)
run	create and start a new container
--rm	delete the container when it exits
docker.io/library/alpine	the image to run
mount	Attach a filesystem to a folder
-t tmpfs	filesystem type
--privileged	give the container almost full host access
sh	Run a shell
-c	run this command string'
S_EXPECT='mount: permission denied (are you root?)
MOUNTED'
S_CHECK=''
