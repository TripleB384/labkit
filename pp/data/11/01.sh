S_TITLE='Before creating accounts, check who YOU are and what groups you'\''re in.'
S_CMD='whoami
id
groups'
S_WHY='Before you manage other people, know your own identity and powers. The sudo group is what lets you run admin commands.'
S_DOES='Prints your username, your UID/GID and all groups, then just the group names.'
S_PARTS='whoami	Your username
id	Show user ID, group ID and groups
groups	Show which groups you'\''re in'
S_EXPECT='Your username, then uid=1000(you) gid=1000(you) groups=...,sudo,...'
S_CHECK=''
