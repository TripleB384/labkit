S_TITLE='Lab done. Remove the test service and timer cleanly.'
S_CMD='sudo systemctl disable --now poolapp poolreport.timer
sudo rm -r /etc/systemd/system/poolapp.service /etc/systemd/system/poolapp.service.d /etc/systemd/system/poolreport.*
sudo systemctl daemon-reload
systemctl status poolapp'
S_WHY='Remove what you added so the server stays clean.'
S_DOES='Stops and disables both units, deletes their files and the override folder, reloads, and proves poolapp is gone.'
S_PARTS='sudo	Run the rest as root (admin)
systemctl	Control systemd services and units
disable	don'\''t start it at boot
--now	also start/stop it right now
rm	Delete files
-r	recursive: folders and everything in them
/etc/systemd/system/poolapp.service	where YOUR unit files go (wins over package files)
daemon-reload	re-read unit files after you change them
status	show state and recent logs'
S_EXPECT='Removed ... symlinks
Unit poolapp.service could not be found.'
S_CHECK='! systemctl cat poolapp >/dev/null 2>&1'
