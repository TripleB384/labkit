S_TITLE='Pause the hog without killing it, check its state, then let it continue.'
S_CMD='kill -STOP $(pgrep cpuhog)
ps -o pid,stat,comm -p $(pgrep cpuhog)
kill -CONT $(pgrep cpuhog)'
S_WHY='STOP and CONT let you pause a process to investigate without losing it.'
S_DOES='Pauses the hog (state T), shows it, then resumes it.'
S_PARTS='kill	Send a signal to a process (default 15 TERM = please stop)
-STOP	pause it
$(pgrep cpuhog)	$( ) runs the command inside and pastes its result here
pgrep	Find process IDs by name
ps	List processes
-o pid,stat,comm	choose the columns
-p $(pgrep cpuhog)	only this process ID
-CONT	un-pause it'
S_EXPECT='STAT T  (T = stopped)'
S_CHECK=''
