S_TITLE='Offboarding day. Remove Dev the proper way, and Ana the lazy way, and see what'\''s left behind.'
S_CMD='sudo userdel -r dpatel
sudo userdel areyes
ls /home'
S_WHY='userdel without -r leaves the home folder behind. Sometimes that'\''s on purpose (keep their files), often it'\''s a mess.'
S_DOES='Deletes dpatel with his home folder, deletes areyes but leaves hers, then lists /home.'
S_PARTS='sudo	Run the rest as root (admin)
userdel	Delete a user account
-r	also delete their home folder
ls	List files'
S_EXPECT='dpatel'\''s home is gone. areyes is still in /home.'
S_CHECK='! id dpatel >/dev/null 2>&1 && ! id areyes >/dev/null 2>&1'
