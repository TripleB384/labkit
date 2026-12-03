S_TITLE='Read the unit file prepared for poolapp.'
S_CMD='cd ~/linuxlab2
cat units/poolapp.service'
S_WHY='[Unit] describes it, [Service] says how to run it, [Install] says when to start it at boot.'
S_DOES='Prints the unit file prepared for poolapp.'
S_PARTS='cd	Change directory (move to another folder)
~/linuxlab2	~ = your home folder
cat	Print a file'\''s contents'
S_EXPECT='[Unit] Description ...
[Service] ExecStart=/home/<you>/linuxlab2/scripts/poolapp.sh, Restart=on-failure
[Install] WantedBy=multi-user.target'
S_CHECK=''
