S_TITLE='Set up Ana'\''s account: home folder, full name, bash shell, and the sales group.'
S_CMD='sudo useradd -m -c "Ana Reyes" -s /bin/bash -G sales areyes
id areyes
getent passwd areyes'
S_WHY='Without -m there'\''s no home folder. Without -s the user may get /bin/sh, which is barebones.'
S_DOES='Creates areyes with a home folder (-m), her full name (-c), the bash shell (-s) and the sales group (-G), then shows her IDs and passwd line.'
S_PARTS='sudo	Run the rest as root (admin)
useradd	Create a user account
-m	make a home folder
-c "Ana Reyes"	comment: the full name
-s /bin/bash	login shell
-G sales	extra groups
id	Show user ID, group ID and groups
getent	Look up entries in system databases
passwd	look in the user account list'
S_EXPECT='uid=1001(areyes) gid=1003(areyes) groups=1003(areyes),1001(sales)
areyes:x:1001:1003:Ana Reyes:/home/areyes:/bin/bash'
S_CHECK='id -nG areyes 2>/dev/null | grep -qw sales && [ -d /home/areyes ]'
