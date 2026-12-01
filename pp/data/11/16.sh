S_TITLE='Wrap up: clean out the remaining test accounts and groups.'
S_CMD='sudo userdel -r bcarter
sudo userdel -r cdiaz
sudo rm -rf /home/areyes
sudo groupdel sales
sudo groupdel customer-care
sudo rm /etc/skel/WELCOME.txt'
S_WHY='Leave the server clean. Old test accounts are a security risk.'
S_DOES='Removes the last accounts, Ana'\''s leftover folder, both groups, and the welcome file.'
S_PARTS='sudo	Run the rest as root (admin)
userdel	Delete a user account
-r	also delete their home folder
rm	Delete files
-rf	-r recursive: folders and everything in them; -f force: no questions, no errors
groupdel	Delete a group
/etc/skel/WELCOME.txt	template copied into every new home folder'
S_EXPECT='No output = all removed. (A '\''mail spool not found'\'' note is fine.)'
S_CHECK='! getent group sales >/dev/null && ! id bcarter >/dev/null 2>&1 && ! id cdiaz >/dev/null 2>&1'
