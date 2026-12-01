S_TITLE='Make it start on every boot.'
S_CMD='sudo systemctl enable poolapp
systemctl is-enabled poolapp'
S_WHY='start only lasts until reboot. enable makes it start every boot.'
S_DOES='Enables poolapp (creates a link in multi-user.target.wants) and confirms it.'
S_PARTS='sudo	Run the rest as root (admin)
systemctl	Control systemd services and units
enable	start it at every boot
is-enabled	answer: enabled at boot?'
S_EXPECT='Created symlink /etc/systemd/system/multi-user.target.wants/poolapp.service → ...
enabled'
S_CHECK='systemctl is-enabled --quiet poolapp'
