S_TITLE='Delete only the backups older than 30 days. Confirm each one.'
S_CMD='find projects -name "*.bak" -mtime +30 -exec rm -i {} \;
ls projects/old'
S_WHY='-exec runs a command on every file find returns. rm -i asks first, so you can'\''t delete the wrong thing.'
S_DOES='Finds .bak files older than 30 days and deletes each one after asking you. Type y and press Enter.'
S_PARTS='find	Search for files live on disk
projects	where to start searching
-name "*.bak"	match this file name (* = anything)
-mtime +30	match by days since modified (+30 = more than 30)
-exec	run a command on every match
rm	Delete files
-i	ask before each delete
{}	find fills in each file it found here
\;	marks the end of find'\''s -exec command
ls	List files'
S_EXPECT='rm: remove regular file '\''projects/old/notes.txt.bak'\''? y
Only notes.txt.bak is gone. draft.txt.bak stays.'
S_CHECK='[ ! -e ~/linuxlab2/projects/old/notes.txt.bak ] && [ -e ~/linuxlab2/projects/old/draft.txt.bak ]'
