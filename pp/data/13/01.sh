S_TITLE='Refresh the server'\''s list of available software first.'
S_CMD='sudo apt update'
S_WHY='apt works from a downloaded list. If the list is old, you install old versions or get '\''not found'\''.'
S_DOES='Downloads the latest package lists from every repo.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
update	download the latest list of available packages'
S_EXPECT='Hit / Get lines ... Reading package lists... Done'
S_CHECK=''
