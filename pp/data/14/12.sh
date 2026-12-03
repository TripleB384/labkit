S_TITLE='Wait a minute, then confirm the timer ran the report.'
S_CMD='cat report.log
sudo journalctl -u poolreport -n 3 --no-pager'
S_WHY='Confirm the job ran, both in its output and in the journal.'
S_DOES='Shows the report log and the last journal lines for the report service.'
S_PARTS='cat	Print a file'\''s contents
sudo	Run the rest as root (admin)
journalctl	Read systemd'\''s logs (the journal)
-u poolreport	only this unit (service)
-n 3	only the last 3 lines
--no-pager	print it all instead of opening a pager'
S_EXPECT='... nightly report ran
Started poolreport.service ... Finished ...'
S_CHECK=''
