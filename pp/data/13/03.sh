S_TITLE='Install it and try it.'
S_CMD='sudo apt install -y cowsay
/usr/games/cowsay "Pool Pros"'
S_WHY='-y answers yes for you, which is how scripts install things.'
S_DOES='Installs cowsay and runs it.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
install	install the package plus anything it needs
-y	answer yes automatically, no prompt
/usr/games/cowsay	run this script or program'
S_EXPECT='A cow saying Pool Pros.'
S_CHECK='dpkg -s cowsay >/dev/null 2>&1'
