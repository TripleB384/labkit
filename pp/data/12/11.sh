S_TITLE='Someone ran a job with nohup so it survives logout. Stop it by name, and look at the signal list.'
S_CMD='nohup ./scripts/cpuhog.sh > /dev/null 2>&1 &
pkill cpuhog
kill -l | head -2'
S_WHY='pkill and killall find processes by name so you don'\''t have to look up the PID.'
S_DOES='Starts the hog immune to logout, kills it by name, and prints the start of the signal list.'
S_PARTS='nohup	Keep the command running after you log out
./scripts/cpuhog.sh	run this script or program
>	save output to a file (overwrites it)
/dev/null	the trash can: anything sent here disappears
2>&1	send errors to the same place as normal output
&	run it in the background
pkill	Send a signal to processes by name
kill	Send a signal to a process (default 15 TERM = please stop)
-l	list all signal names
|	pipe: send the output of the left command into the next one
head	Show the first lines of a file (default 10)
-2	show the first 2 lines'
S_EXPECT=' 1) SIGHUP  2) SIGINT ... 9) SIGKILL ... 15) SIGTERM'
S_CHECK='! ps -C cpuhog.sh -o stat= | grep -q '\''^[^Z]'\'''
