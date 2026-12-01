S_TITLE='Read Priya'\''s new-hire list and create the sales and support teams as groups.'
S_CMD='cd ~/linuxlab2
cat newhires.csv
sudo groupadd sales
sudo groupadd support
getent group sales support'
S_WHY='Create groups first. useradd -G fails if the group doesn'\''t exist yet.'
S_DOES='Reads the new-hire list, makes two groups, and confirms they exist.'
S_PARTS='cd	Change directory (move to another folder)
~/linuxlab2	~ = your home folder
cat	Print a file'\''s contents
sudo	Run the rest as root (admin)
groupadd	Create a group
getent	Look up entries in system databases
group	look in the group list'
S_EXPECT='4 people: areyes, bcarter, cdiaz, dpatel
sales:x:1001:
support:x:1002:  (numbers may differ)'
S_CHECK='getent group sales >/dev/null && getent group support >/dev/null'
