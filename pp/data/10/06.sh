S_TITLE='Prove the difference: delete the original homepage and see which link survives. Then put it back.'
S_CMD='rm projects/web/index.html
cat archive/index-hard.html
mv deploy-link /tmp/ && ls -l /tmp/deploy-link
cat /tmp/deploy-link
rm /tmp/deploy-link
cp archive/index-hard.html projects/web/index.html'
S_WHY='Hard links keep the data alive. A soft link with a full path still works after being moved, but one with a relative path would break.'
S_DOES='Deletes the original file and reads the hard link (still works). Moves the soft link and reads it (works, because it stored a full path). Then restores the homepage.'
S_PARTS='rm	Delete files
cat	Print a file'\''s contents
mv	Move or rename
&&	run the next command only if this one worked
ls	List files
-l	long format: permissions, owner, size, date
cp	Copy files
/tmp/	the temp folder, used here to prove a moved soft link still works
archive/index-hard.html	the new hard link'\''s name'
S_EXPECT='<h1>Pool Pros</h1>  (the hard link still has the data)
The soft link still points at the full path, so it works anywhere it'\''s moved.
#!/bin/bash
echo deploy'
S_CHECK='[ -f ~/linuxlab2/projects/web/index.html ]'
