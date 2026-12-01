S_TITLE='Install the container tool Marcus picked.'
S_CMD='sudo apt install -y podman
podman --version'
S_WHY='Podman is daemonless and rootless, so it'\''s the safer choice, and it'\''s what Red Hat ships.'
S_DOES='Installs podman and shows its version.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
install	install the package plus anything it needs
-y	answer yes automatically, no prompt
podman	Container engine (works like docker)
--version	show the version'
S_EXPECT='podman version 3.4.x (Ubuntu 22.04) or 4.x / 5.x (newer)'
S_CHECK='command -v podman >/dev/null'
