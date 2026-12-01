L_TITLE='Processes & Jobs'
L_OBJ='2.3'
L_TICKET='PP-112'
L_FROM='Marcus Bell, Senior Sysadmin (your mentor)'
L_SUBJECT='Something is eating the CPU'
L_BODY='Customers say the site is slow. My guess is a runaway process. Our app (poolapp) should be running, but something else might be hogging the CPU. Find them, figure out who started what, slow down or stop the bad one, and set up the nightly report to run on a schedule.'
L_CLOSE='CPU hog found and handled, app status understood, and the report runs on a schedule.'
L_STEPS=18
L_STUCK='• pgrep finds nothing: The process already ended. Start it again.
• $(pgrep cpuhog) gives 2 PIDs: Two copies are running. Run pkill cpuhog and start one again.
• Terminal stuck / CPU fan loud: Press Ctrl+C. Or open a new terminal and run pkill cpuhog.
• at: command not found: sudo apt install -y at'
