S_TITLE='Look at the schedules that already run on this server.'
S_CMD='ls /etc/cron.d /etc/cron.daily
cat /etc/anacrontab 2>/dev/null || echo "anacron is not installed here (common on servers)"'
S_WHY='The system already runs scheduled jobs. Knowing where they live helps you find them.'
S_DOES='Lists system cron folders and shows the anacron schedule.'
S_PARTS='ls	List files
/etc/cron.d	system cron schedules
cat	Print a file'\''s contents
/etc/anacrontab	anacron'\''s schedule
2>	save only errors to a file
/dev/null	the trash can: anything sent here disappears
|	pipe: send the output of the left command into the next one
echo	Print text'
S_EXPECT='Daily jobs like logrotate.
anacrontab lines: period delay job-id command.'
S_CHECK=''
