S_TITLE='Marcus wants a shortcut to the deploy script, and a safety copy of the homepage that can'\''t be lost by accident. Make one soft link and one hard link, then compare them.'
S_CMD='ln -s ~/linuxlab2/projects/web/deploy.sh deploy-link
ln projects/web/index.html archive/index-hard.html
ls -li projects/web/index.html archive/index-hard.html deploy-link'
S_WHY='Hard vs soft links is one of the most tested ideas in 2.1. Seeing the inode numbers match makes it click.'
S_DOES='Makes a soft link (a shortcut that stores a path) and a hard link (a second name for the same data), then lists them with inode numbers.'
S_PARTS='ln	Make a link to a file (hard link by default)
-s	symbolic link (points to the path)
~/linuxlab2/projects/web/deploy.sh	~ = your home folder
ls	List files
-li	-l long format: permissions, owner, size, date; -i show inode numbers
ln (no -s)	hard link: a second name for the SAME inode
archive/index-hard.html	the new hard link'\''s name'
S_EXPECT='The two index files show the SAME inode number (first column) and a link count of 2.
deploy-link -> /home/<you>/linuxlab2/projects/web/deploy.sh'
S_CHECK='[ -L ~/linuxlab2/deploy-link ] && [ "$(stat -c %h ~/linuxlab2/projects/web/index.html)" -ge 2 ]'
