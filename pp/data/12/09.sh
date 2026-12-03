S_TITLE='Ask it nicely to stop (the default signal).'
S_CMD='kill $(pgrep cpuhog)
sleep 1
pgrep cpuhog || echo "cpuhog gone"'
S_WHY='Always try the polite SIGTERM first. It lets programs save their work.'
S_DOES='Sends signal 15 to the hog and confirms it'\''s gone.'
S_PARTS='kill	Send a signal to a process (default 15 TERM = please stop)
$(pgrep cpuhog)	$( ) runs the command inside and pastes its result here
pgrep	Find process IDs by name
sleep	Wait this many seconds
|	pipe: send the output of the left command into the next one
echo	Print text'
S_EXPECT='cpuhog gone'
S_CHECK='! ps -C cpuhog.sh -o stat= | grep -q '\''^[^Z]'\'''
