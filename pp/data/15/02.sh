S_TITLE='Download a tiny Linux image to experiment with.'
S_CMD='podman pull docker.io/library/alpine
podman images'
S_WHY='Images are the templates every container starts from.'
S_DOES='Downloads the tiny alpine Linux image and lists your images.'
S_PARTS='podman	Container engine (works like docker)
pull	download an image
images	list images you have'
S_EXPECT='Writing manifest ... Storing signatures
REPOSITORY  TAG  IMAGE ID  CREATED  SIZE
docker.io/library/alpine  latest  ...  ~8 MB'
S_CHECK='podman image exists docker.io/library/alpine'
