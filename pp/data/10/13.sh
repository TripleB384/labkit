S_TITLE='Get the details on a file, and how much space each folder uses.'
S_CMD='stat projects/web/index.html
du -sh projects/*
df -h ~'
S_WHY='stat answers '\''when was this changed and by whom'\''. du answers '\''what'\''s eating my space'\''. df answers '\''how full is the disk'\''.'
S_DOES='Shows full details for one file, the size of each project folder, and free space on your disk.'
S_PARTS='stat	Show a file'\''s inode, size, permissions and times
du	Disk usage: how much space files/folders use
-sh	-s summary: one total per item; -h human-readable sizes
df	Disk free: space used and left on each filesystem
-h	human-readable sizes (M, G)
~	~ = your home folder'
S_EXPECT='File, Size, Inode, Links, Access (0664/-rw-rw-r--) ...
web about 5.1M, old about 2.1M
Then your disk'\''s size and free space.'
S_CHECK=''
