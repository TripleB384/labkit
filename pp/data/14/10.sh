S_TITLE='Confirm systemd picked up the override.'
S_CMD='systemctl cat poolapp
systemctl show poolapp -p Restart'
S_WHY='systemctl cat shows the main file AND every override, so you see the full picture.'
S_DOES='Shows the combined unit and confirms Restart is now always.'
S_PARTS='systemctl	Control systemd services and units
cat	print the unit file plus overrides
show	print unit properties
-p Restart	only this property'
S_EXPECT='The main file, then # /etc/systemd/system/poolapp.service.d/override.conf
Restart=always'
S_CHECK='systemctl show poolapp -p Restart | grep -q always'
