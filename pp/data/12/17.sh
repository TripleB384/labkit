S_TITLE='Run the report once, one minute from now, without cron.'
S_CMD='sudo apt install -y at
echo "$HOME/linuxlab2/scripts/report.sh" | at now + 1 minute
atq'
S_WHY='at is for one-time jobs. cron is for repeating ones.'
S_DOES='Installs at, schedules the report once in 1 minute, and lists the queue.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
install	install the package plus anything it needs
-y	answer yes automatically, no prompt
echo	Print text
|	pipe: send the output of the left command into the next one
at	Run a command once, at a set time
now + 1 minute	when to run it
atq	List jobs waiting in the at queue'
S_EXPECT='job 1 at ...
1  <date>  a  <you>'
S_CHECK='command -v at >/dev/null'
