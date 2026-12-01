S_TITLE='Start the company app in the background so it'\''s running like in production.'
S_CMD='cd ~/linuxlab2
./scripts/poolapp.sh &
jobs
echo $!'
S_WHY='& runs it in the background so you keep your prompt. $! is the PID of the last background job.'
S_DOES='Starts the fake app in the background, lists your jobs, and prints the app'\''s PID.'
S_PARTS='cd	Change directory (move to another folder)
~/linuxlab2	~ = your home folder
./scripts/poolapp.sh	run this script or program
&	run it in the background
jobs	List this shell'\''s background and paused jobs
echo	Print text
$!	PID of the last background job'
S_EXPECT='[1]+  Running   ./scripts/poolapp.sh &
Then its PID.'
S_CHECK='pgrep -x poolapp.sh >/dev/null'
