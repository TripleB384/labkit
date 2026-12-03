S_TITLE='Now Jordan'\''s real request: install the nginx web server.'
S_CMD='sudo apt install -y nginx
curl -s localhost | grep title'
S_WHY='This is the real job: get a web server running.'
S_DOES='Installs nginx (it starts automatically) and fetches the page title from it.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
install	install the package plus anything it needs
-y	answer yes automatically, no prompt
curl	Fetch a web address from the terminal
-s	silent: no progress bar
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
title	the pattern to search for'
S_EXPECT='<title>Welcome to nginx!</title>'
S_CHECK='curl -s localhost | grep -qi nginx'
