S_TITLE='Find the app'\''s process three different ways.'
S_CMD='pgrep -a poolapp
ps aux | grep [p]oolapp
ps -o pid,ppid,stat,ni,comm -p $(pgrep poolapp)'
S_WHY='On the exam and at work you'\''ll use all three. pgrep is fastest, ps gives the most detail.'
S_DOES='Finds poolapp by name with pgrep, with ps + grep, then shows chosen columns (PID, parent, state, niceness, name).'
S_PARTS='pgrep	Find process IDs by name
-a	also show the full command
ps	List processes
aux	every process, BSD style
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
[p]oolapp	the pattern to search for; [p] trick: matches '\''p'\'' but stops grep from finding its own command
-o pid,ppid,stat,ni,comm	choose the columns
-p $(pgrep poolapp)	only this process ID'
S_EXPECT='PID  PPID STAT NI COMMAND
1234 1200 S     0 poolapp.sh'
S_CHECK=''
