L_TITLE='systemd'
L_OBJ='2.5'
L_TICKET='PP-114'
L_FROM='Marcus Bell, Senior Sysadmin (your mentor)'
L_SUBJECT='Make poolapp a real service'
L_BODY='Right now poolapp only runs if someone starts it by hand, and it dies when it crashes. Turn it into a proper systemd service that starts at boot and restarts itself if it crashes. Then move the nightly report from cron to a systemd timer. The unit files are ready in ~/linuxlab2/units.'
L_CLOSE='poolapp is a real service: starts at boot, survives crashes, and the report runs on a timer.'
L_STEPS=15
L_STUCK='• Failed to start: Unit not found: Did you run sudo systemctl daemon-reload after copying the file?
• status shows '\''failed'\'' with code=exited, status=203/EXEC: The script path is wrong or not executable. Rerun the Unit 2 setup, then copy the unit file again.
• Stuck in the systemctl edit editor: nano: Ctrl+X, then Y to save. vim: Esc, then :wq
• System has not been booted with systemd: You'\''re in a container or WSL1. Use a full Linux VM.'
