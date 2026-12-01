S_TITLE='Confirm poolapp is actually doing its job.'
S_CMD='sleep 6; tail -3 poolapp.log'
S_WHY='active (running) doesn'\''t prove the app works. Check its actual output.'
S_DOES='Waits 6 seconds and shows the newest heartbeat lines.'
S_PARTS='sleep	Wait this many seconds
;	then run the next command
tail	Show the last lines of a file (default 10)
-3	show the last 3 lines'
S_EXPECT='HH:MM:SS poolapp heartbeat (new lines every 5 seconds)'
S_CHECK=''
