S_TITLE='Marcus wants it to ALWAYS restart, not just on failure. Add an override without editing the original file.'
S_CMD='sudo systemctl edit poolapp'
S_WHY='Override files survive package updates. Editing the main file directly may not.'
S_DOES='Opens an editor for an override file. You add two lines, save and exit.'
S_PARTS='sudo systemctl edit poolapp	open an override file for poolapp in an editor
[Service]	the section the setting belongs to
Restart=always	restart it no matter why it stopped'
S_EXPECT='An editor opens. Between the comment lines that say to add content, type:
[Service]
Restart=always
Then save and exit (nano: Ctrl+O, Enter, Ctrl+X).'
S_CHECK=''
