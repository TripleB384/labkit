S_TITLE='Carla'\''s account is only for a service. Block her from logging in at all.'
S_CMD='sudo usermod -s /usr/sbin/nologin cdiaz
getent passwd cdiaz
sudo su - cdiaz'
S_WHY='Service accounts run programs but should never be used to log in. nologin is a fake shell that refuses.'
S_DOES='Changes Carla'\''s login shell to nologin, shows her passwd line, then tries to switch to her and gets refused.'
S_PARTS='sudo	Run the rest as root (admin)
usermod	Change a user account
-s /usr/sbin/nologin	change the login shell
getent	Look up entries in system databases
passwd	look in the user account list
su	Switch user
-	full login as that user'
S_EXPECT='...:/home/cdiaz:/usr/sbin/nologin
This account is currently not available.'
S_CHECK='getent passwd cdiaz | grep -q nologin'
