S_TITLE='Get to know the boss process. See systemd at PID 1 and what'\''s already running.'
S_CMD='ps -p 1 -o pid,comm
systemctl get-default
systemctl list-units --type=service --state=running | head'
S_WHY='Everything else in this lesson goes through PID 1. Seeing it makes systemd real.'
S_DOES='Shows PID 1 is systemd, shows the default boot target, and lists running services.'
S_PARTS='ps	List processes
-p 1	only this process ID
-o pid,comm	choose the columns
systemctl	Control systemd services and units
get-default	show the boot target
list-units	list loaded units
--type=service	only this unit type
--state=running	only units in this state
|	pipe: send the output of the left command into the next one
head	Show the first lines of a file (default 10)'
S_EXPECT='1 systemd
multi-user.target or graphical.target
A list: cron.service, ssh.service ...'
S_CHECK=''
