S_TITLE='The API container and the website must talk to each other. Put them on one network.'
S_CMD='podman network create poolnet
podman run -d --name api --network poolnet docker.io/library/nginx:alpine
API_IP=$(podman inspect api --format '\''{{.NetworkSettings.Networks.poolnet.IPAddress}}'\'')
echo $API_IP
podman run --rm --network poolnet docker.io/library/alpine wget -qO- http://$API_IP | grep title
podman network ls'
S_WHY='Apps made of several containers need a shared network to talk.'
S_DOES='Makes a network, starts an api container on it, finds its IP, and fetches its page from another container on the same network.'
S_PARTS='podman	Container engine (works like docker)
network	manage networks
create	create
run	create and start a new container
-d	detached: run in the background
--name api	name the container
--network poolnet	join this network
docker.io/library/nginx:alpine	the image to run
API_IP=	save the result in a variable named API_IP
$(podman inspect api --format '\''{{.NetworkSettings.Networks.poolnet.IPAddress}}'\'')	$( ) runs the command inside and pastes its result here
inspect	show a container'\''s or image'\''s full details
--format '\''{{.NetworkSettings.Networks.poolnet.IPAddress}}'\''	pick exactly which fields to print
echo	Print text
$API_IP	the value saved in the variable API_IP
--rm	delete the container when it exits
docker.io/library/alpine	the image to run
wget	Download a web address
-qO-	quiet, and print the page on screen instead of saving it
http://$API_IP	a web address built from that variable
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
title	the pattern to search for
ls	list'
S_EXPECT='10.89.0.2 (or similar)
<title>Welcome to nginx!</title>
poolnet  bridge'
S_CHECK='podman network exists poolnet'
