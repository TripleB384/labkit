S_TITLE='Move the nightly report from cron to a systemd timer.'
S_CMD='sudo cp units/poolreport.service units/poolreport.timer /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl enable --now poolreport.timer
systemctl list-timers | grep pool'
S_WHY='Timers are systemd'\''s replacement for cron, with logging built in.'
S_DOES='Installs the report service and timer, reloads, enables and starts the timer, and lists it.'
S_PARTS='sudo	Run the rest as root (admin)
cp	Copy files
/etc/systemd/system/	where YOUR unit files go (wins over package files)
systemctl	Control systemd services and units
daemon-reload	re-read unit files after you change them
enable	start it at every boot
--now	also start/stop it right now
list-timers	list timers and their next run
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
pool	the pattern to search for'
S_EXPECT='NEXT ... LEFT ... poolreport.timer  poolreport.service'
S_CHECK='systemctl is-active --quiet poolreport.timer'
