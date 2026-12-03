S_TITLE='Build Jordan'\''s landing page into our own image.'
S_CMD='cd ~/linuxlab2/container
cat Containerfile
podman build -t poolsite:1.0 .
podman images | grep poolsite'
S_WHY='Building your own image is how real apps get shipped.'
S_DOES='Shows the Containerfile and builds it into an image tagged poolsite:1.0.'
S_PARTS='cd	Change directory (move to another folder)
~/linuxlab2/container	~ = your home folder
cat	Print a file'\''s contents
podman	Container engine (works like docker)
build	build an image from a Containerfile
-t poolsite:1.0	tag (name:version) for the built image
images	list images you have
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
poolsite	the pattern to search for'
S_EXPECT='STEP 1/4: FROM ... STEP 2/4: COPY ...
Successfully tagged localhost/poolsite:1.0'
S_CHECK='podman image exists localhost/poolsite:1.0'
