S_TITLE='Maintenance window: block poolapp from starting at all, prove it, then unblock it.'
S_CMD='sudo systemctl stop poolapp
sudo systemctl mask poolapp
sudo systemctl start poolapp
sudo systemctl unmask poolapp'
S_WHY='mask is stronger than disable. It'\''s how you make sure a risky service can never start.'
S_DOES='Stops poolapp, masks it, proves start fails, then unmasks it.'
S_PARTS='sudo	Run the rest as root (admin)
systemctl	Control systemd services and units
stop	stop it now
mask	block it from starting at all
start	start it now
unmask	undo mask'
S_EXPECT='Created symlink ... → /dev/null
Failed to start poolapp.service: Unit poolapp.service is masked.
Removed ...'
S_CHECK='! systemctl is-enabled poolapp 2>/dev/null | grep -q masked'
