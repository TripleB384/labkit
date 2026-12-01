S_TITLE='Ship it! Then clean up everything from testing.'
S_CMD='podman rm -f web pool api
podman network rm poolnet
podman volume rm pooldata
podman image prune -a -f
podman ps -a
podman images'
S_WHY='Prune commands clean up what you no longer use. They'\''re on the exam by name.'
S_DOES='Force-removes all three containers, the network and the volume, prunes unused images, and shows empty lists.'
S_PARTS='podman	Container engine (works like docker)
rm	delete containers
-f	force
network	manage networks
volume	manage volumes
image	manage images
prune	delete unused ones
-a	all (ps: include stopped; prune: all unused images)
ps	list running containers
images	list images you have'
S_EXPECT='Both lists are empty (or nearly).'
S_CHECK='[ -z "$(podman ps -aq)" ]'
