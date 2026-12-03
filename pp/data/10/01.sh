S_TITLE='Open the shared folder and take a look around.'
S_CMD='cd ~/linuxlab2
ls -l
ls -la projects/web'
S_WHY='Always look before you change anything. You need to know what'\''s there.'
S_DOES='Moves you into the lab folder and lists it twice: the top level, then the web folder including hidden files.'
S_PARTS='cd	Change directory (move to another folder)
~/linuxlab2	~ = your home folder
ls	List files
-l	long format: permissions, owner, size, date
-la	-l long format: permissions, owner, size, date; -a show hidden files too'
S_EXPECT='configs  container  newhires.csv  projects  scripts  units
Then the web files, including deploy.sh and secrets.txt.'
S_CHECK=''
