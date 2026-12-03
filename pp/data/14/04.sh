S_TITLE='Install the service, tell systemd about it, and start it.'
S_CMD='sudo cp units/poolapp.service /etc/systemd/system/
sudo systemctl daemon-reload
sudo systemctl start poolapp
systemctl status poolapp --no-pager'
S_WHY='daemon-reload is required after adding or changing a unit file. Forgetting it is a classic mistake.'
S_DOES='Copies the unit into place, reloads systemd, starts poolapp, and shows its status.'
S_PARTS='sudo	Run the rest as root (admin)
cp	Copy files
/etc/systemd/system/	where YOUR unit files go (wins over package files)
systemctl	Control systemd services and units
daemon-reload	re-read unit files after you change them
start	start it now
status	show state and recent logs
--no-pager	print instead of opening a pager'
S_EXPECT='Active: active (running)
Main PID: 2345 (poolapp.sh)'
S_CHECK='systemctl is-active --quiet poolapp'
