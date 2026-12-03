S_TITLE='Wait two minutes, confirm it ran, then remove the test schedule.'
S_CMD='cat ~/linuxlab2/report.log
crontab -r
crontab -l'
S_WHY='Always remove test schedules or they run forever.'
S_DOES='Shows the report log, deletes your whole crontab, then confirms it'\''s empty.'
S_PARTS='cat	Print a file'\''s contents
~/linuxlab2/report.log	~ = your home folder
crontab	Edit or view your scheduled (cron) jobs
-r	remove all your cron jobs
-l	list your cron jobs'
S_EXPECT='2026-.. nightly report ran (one line per minute)
no crontab for <you>'
S_CHECK='! crontab -l 2>/dev/null | grep -q report.sh && [ -s ~/linuxlab2/report.log ]'
