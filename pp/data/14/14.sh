S_TITLE='Check for errors since boot, then watch poolapp'\''s logs live.'
S_CMD='sudo journalctl -b -p err --no-pager | tail -5
sudo journalctl -u poolapp -f
(press Ctrl+C to stop)'
S_WHY='-p err filters to errors. -f follows live like tail -f.'
S_DOES='Shows errors from this boot, then follows poolapp'\''s log live. Press Ctrl+C to stop.'
S_PARTS='sudo	Run the rest as root (admin)
journalctl	Read systemd'\''s logs (the journal)
-b	only since this boot
-p err	only this priority or worse (err = errors)
--no-pager	print it all instead of opening a pager
|	pipe: send the output of the left command into the next one
tail	Show the last lines of a file (default 10)
-5	show the last 5 lines
-u poolapp	only this unit (service)
-f	follow: keep showing new lines live
Ctrl+C	stop the running command'
S_EXPECT='Recent errors (if any). Then live heartbeat start/stop lines.'
S_CHECK=''
