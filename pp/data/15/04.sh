S_TITLE='Run a test web server in a container and reach it from the server.'
S_CMD='podman run -d --name web -p 8080:80 docker.io/library/nginx:alpine
podman ps
curl -s localhost:8080 | grep title'
S_WHY='-d runs it in the background. -p 8080:80 sends the host'\''s port 8080 to the container'\''s port 80.'
S_DOES='Starts nginx in a container called web, lists running containers, and fetches its page.'
S_PARTS='podman	Container engine (works like docker)
run	create and start a new container
-d	detached: run in the background
--name web	name the container
-p 8080:80	publish a port: host:container
docker.io/library/nginx:alpine	the image to run
ps	list running containers
curl	Fetch a web address from the terminal
-s	silent: no progress bar
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
title	the pattern to search for'
S_EXPECT='CONTAINER ID  IMAGE ... PORTS 0.0.0.0:8080->80/tcp  NAMES web
<title>Welcome to nginx!</title>'
S_CHECK='curl -s localhost:8080 | grep -qi nginx'
