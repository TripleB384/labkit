S_TITLE='Run our image, and tag it as the latest version.'
S_CMD='podman run -d --name pool -p 8081:80 poolsite:1.0
curl -s localhost:8081
podman tag poolsite:1.0 poolsite:latest
podman images | grep poolsite'
S_WHY='Tags are just names. Two tags can point to the same image ID.'
S_DOES='Runs your image on port 8081, fetches the page, adds a latest tag, and lists both tags.'
S_PARTS='podman	Container engine (works like docker)
run	create and start a new container
-d	detached: run in the background
--name pool	name the container
-p 8081:80	publish a port: host:container
poolsite:1.0	the image to run
curl	Fetch a web address from the terminal
-s	silent: no progress bar
tag	give an image another name
images	list images you have
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
poolsite	the pattern to search for'
S_EXPECT='<h1>Pool Pros - running in a container</h1>
Two tags, SAME image ID.'
S_CHECK='podman image exists localhost/poolsite:latest'
