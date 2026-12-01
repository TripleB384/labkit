S_TITLE='Marcus asks: what did that package install, and which package owns the ls command?'
S_CMD='dpkg -l cowsay
dpkg -L cowsay | head -5
dpkg -S /usr/bin/ls'
S_WHY='dpkg -S is the fastest way to answer '\''what package did this file come from?'\'''
S_DOES='Shows cowsay'\''s install status (ii = installed), the files it added, and which package owns ls.'
S_PARTS='dpkg	Low-level Debian package tool
-l	list packages and their status
-L	list the files a package installed
|	pipe: send the output of the left command into the next one
head	Show the first lines of a file (default 10)
-5	show the first 5 lines
-S	find which package owns a file'
S_EXPECT='ii  cowsay ...  (ii = installed)
The files it installed
coreutils: /usr/bin/ls'
S_CHECK=''
