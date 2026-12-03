S_TITLE='Rosa wants the report script to run automatically. Schedule it every minute for testing.'
S_CMD='(crontab -l 2>/dev/null; echo "* * * * * $HOME/linuxlab2/scripts/report.sh") | crontab -
crontab -l'
S_WHY='Five fields: minute, hour, day of month, month, day of week. * * * * * = every minute.'
S_DOES='Adds a cron line that runs the report every minute, then lists your crontab.'
S_PARTS='( )	run the commands inside as one group, so their output goes into one pipe
crontab	Edit or view your scheduled (cron) jobs
-l	list your cron jobs
2>	save only errors to a file
/dev/null	the trash can: anything sent here disappears
;	then run the next command
echo	Print text
"* * * * * $HOME/linuxlab2/scripts/report.sh"	a cron line: 5 time fields (minute hour day month weekday; * = every), then the command to run
|	pipe: send the output of the left command into the next one
-	read the new schedule from the pipe'
S_EXPECT='* * * * * /home/<you>/linuxlab2/scripts/report.sh'
S_CHECK='crontab -l 2>/dev/null | grep -q report.sh'
