S_TITLE='Marcus'\''s worry: find any file that ANYONE can change, then lock it down so only you can read it.'
S_CMD='find projects -type f -perm 777
ls -l projects/web/secrets.txt
chmod 600 projects/web/secrets.txt
ls -l projects/web/secrets.txt'
S_WHY='A world-writable password file is a real security hole. find -perm is how admins hunt for them.'
S_DOES='Finds regular files with permissions exactly 777, shows the bad permissions, changes them to 600 (owner read/write only), and shows the fix.'
S_PARTS='find	Search for files live on disk
projects	where to start searching
-type f	f = files, d = folders
-perm 777	match exact permissions (777 = anyone can do anything)
ls	List files
-l	long format: permissions, owner, size, date
chmod 600	change permissions: 6 = read+write for the owner, 0 = nothing for the group, 0 = nothing for everyone else'
S_EXPECT='projects/web/secrets.txt
-rwxrwxrwx ... secrets.txt
-rw------- ... secrets.txt'
S_CHECK='[ "$(stat -c %a ~/linuxlab2/projects/web/secrets.txt)" = 600 ]'
