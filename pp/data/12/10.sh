S_TITLE='Marcus shows you how to pause a job, send it to the background, and bring it back.'
S_CMD='./scripts/cpuhog.sh
(press Ctrl+Z)
jobs
bg
jobs
fg
(press Ctrl+C)'
S_WHY='This is how you rescue a long command you forgot to start with &.'
S_DOES='Starts the hog in the foreground, pauses it with Ctrl+Z, sends it to the background, brings it back, and ends it with Ctrl+C.'
S_PARTS='./scripts/cpuhog.sh	run this script or program
Ctrl+Z	pause the running command
jobs	List this shell'\''s background and paused jobs
bg	Resume a paused job in the background
fg	Bring a background job back to the front
Ctrl+C	stop the running command'
S_EXPECT='[2]+ Stopped ./scripts/cpuhog.sh
...after bg: Running
fg brings it back. Ctrl+C ends it.'
S_CHECK=''
