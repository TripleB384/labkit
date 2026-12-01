S_TITLE='Look at a service that'\''s already set up properly, cron, as an example.'
S_CMD='systemctl status cron --no-pager
systemctl is-enabled cron
systemctl is-active cron'
S_WHY='Learn from a working service before building your own.'
S_DOES='Shows cron'\''s full status, whether it starts at boot, and whether it'\''s running now.'
S_PARTS='systemctl	Control systemd services and units
status	show state and recent logs
--no-pager	print instead of opening a pager
is-enabled	answer: enabled at boot?
is-active	answer: running now?'
S_EXPECT='● cron.service ... Active: active (running)
enabled
active'
S_CHECK=''
