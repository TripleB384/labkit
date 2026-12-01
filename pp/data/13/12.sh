S_TITLE='Clean up the test tools, and check the sandboxed and Python package tools.'
S_CMD='sudo apt purge -y cowsay
sudo apt autoremove -y
snap list
pip3 --version'
S_WHY='autoremove cleans dependencies nobody needs. snap and pip are other package systems you'\''ll see.'
S_DOES='Purges cowsay, removes unused dependencies, lists snaps, and shows pip'\''s version.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
purge	uninstall it AND delete its config files
-y	answer yes automatically, no prompt
autoremove	remove dependencies nothing needs anymore
snap	Snap sandboxed apps
list	list installed snaps
pip3	Python'\''s package installer'
S_EXPECT='snap list shows snap apps (or '\''command not found'\'' on minimal installs). pip shows its version.'
S_CHECK='! dpkg -s cowsay >/dev/null 2>&1'
