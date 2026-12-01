S_TITLE='Read the app'\''s live details straight from /proc.'
S_CMD='grep -E "Name|State|PPid" /proc/$(pgrep poolapp)/status
ls -l /proc/$(pgrep poolapp)/cwd'
S_WHY='/proc isn'\''t real files on disk. It'\''s the kernel showing you live info about every process.'
S_DOES='Reads the app'\''s name, state and parent from /proc, and shows which folder it'\''s running in.'
S_PARTS='grep	Search text for lines matching a pattern
-E	extended regex (lets | mean OR)
"Name|State|PPid"	the pattern to search for; | = OR
/proc/$(pgrep poolapp)/status	/proc = live info from the kernel (not real files on disk)
ls	List files
-l	long format: permissions, owner, size, date'
S_EXPECT='Name: poolapp.sh
State: S (sleeping)
PPid: 1200
cwd -> /home/<you>/linuxlab2'
S_CHECK=''
