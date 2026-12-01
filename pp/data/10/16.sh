S_TITLE='Someone'\''s "using" the new-hire list. See which process has it open.'
S_CMD='tail -f newhires.csv &
lsof newhires.csv
kill %1'
S_WHY=''\''Device busy'\'' or '\''file in use'\'' errors? lsof tells you which process is holding the file.'
S_DOES='Starts tail watching the file in the background, asks lsof who has it open, then stops tail.'
S_PARTS='tail	Show the last lines of a file (default 10)
-f	follow: keep showing new lines
&	run it in the background
lsof	List open files (who has a file open)
kill	Send a signal to a process (default 15 TERM = please stop)
%1	job number 1 from '\''jobs'\'''
S_EXPECT='COMMAND  PID  USER ... NAME
tail     1234 you  ... newhires.csv'
S_CHECK=''
