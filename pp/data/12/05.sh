S_TITLE='Here'\''s the culprit: a CPU hog someone left running. Start it with a lower priority to simulate it.'
S_CMD='nice -n 10 ./scripts/cpuhog.sh &
sleep 2
ps -o pid,ni,pcpu,stat,comm -p $(pgrep cpuhog)'
S_WHY='Starting a heavy job with nice keeps the server responsive for everyone else.'
S_DOES='Starts the CPU hog with niceness 10, waits 2 seconds, and shows its priority and CPU use.'
S_PARTS='nice	Start a command with a different priority
-n 10	nice value (higher = lower priority)
./scripts/cpuhog.sh	run this script or program
&	run it in the background
sleep	Wait this many seconds
ps	List processes
-o pid,ni,pcpu,stat,comm	choose the columns
-p $(pgrep cpuhog)	only this process ID'
S_EXPECT='PID   NI %CPU STAT COMMAND
1300  10 99.0 RN   cpuhog.sh'
S_CHECK='pgrep -x cpuhog.sh >/dev/null'
