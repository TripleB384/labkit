S_TITLE='Learn the difference between remove and purge (it matters for leftover configs).'
S_CMD='sudo apt remove -y nginx nginx-common
dpkg -l | grep nginx
ls /etc/nginx
sudo apt purge -y nginx-common
ls /etc/nginx'
S_WHY='remove leaves configs behind (status rc). purge removes them. Exam questions test this exact difference.'
S_DOES='Removes nginx, shows rc status and the leftover folder, purges it, and proves the folder is gone.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
remove	uninstall it, but keep its config files
-y	answer yes automatically, no prompt
dpkg	Low-level Debian package tool
-l	list packages and their status
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
nginx	the pattern to search for
ls	List files
/etc/nginx	nginx'\''s config folder
purge	uninstall it AND delete its config files'
S_EXPECT='rc  nginx-common ...  (rc = removed, config left)
The config folder is still there.
After purge: ls: cannot access '\''/etc/nginx'\'''
S_CHECK='[ ! -d /etc/nginx ]'
