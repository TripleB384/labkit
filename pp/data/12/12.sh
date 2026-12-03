S_TITLE='The app froze and won'\''t respond. Force-kill it.'
S_CMD='kill -9 $(pgrep poolapp)
jobs
wc -l poolapp.log'
S_WHY='SIGKILL is the last resort. The process gets no chance to clean up.'
S_DOES='Force-kills the app, lists jobs (shows Killed), and counts how many log lines it wrote.'
S_PARTS='kill	Send a signal to a process (default 15 TERM = please stop)
-9	SIGKILL: stop NOW, can'\''t be ignored
$(pgrep poolapp)	$( ) runs the command inside and pastes its result here
pgrep	Find process IDs by name
jobs	List this shell'\''s background and paused jobs
wc	Count lines, words, bytes
-l	count lines'
S_EXPECT='Killed  ./scripts/poolapp.sh
Then how many heartbeat lines it wrote.'
S_CHECK='! ps -C poolapp.sh -o stat= | grep -q '\''^[^Z]'\'''
