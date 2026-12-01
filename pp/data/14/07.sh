S_TITLE='Rosa'\''s question: "What happens if it crashes?" Crash it on purpose and watch it come back.'
S_CMD='systemctl show poolapp -p MainPID
sudo kill -9 $(pgrep poolapp)
sleep 2
systemctl show poolapp -p MainPID
sudo journalctl -u poolapp -n 5 --no-pager'
S_WHY='Restart= is what makes a service self-healing.'
S_DOES='Notes the PID, kills the app hard, waits, shows a NEW PID, and reads the journal showing the restart.'
S_PARTS='systemctl	Control systemd services and units
show	print unit properties
-p MainPID	only this property
sudo	Run the rest as root (admin)
kill	Send a signal to a process (default 15 TERM = please stop)
-9	SIGKILL: stop NOW, can'\''t be ignored
$(pgrep poolapp)	$( ) runs the command inside and pastes its result here
pgrep	Find process IDs by name
sleep	Wait this many seconds
journalctl	Read systemd'\''s logs (the journal)
-u poolapp	only this unit (service)
-n 5	only the last 5 lines
--no-pager	print it all instead of opening a pager'
S_EXPECT='MainPID= changes to a NEW number.
The journal says: Main process exited, code=killed, status=9/KILL ... Scheduled restart job'
S_CHECK=''
