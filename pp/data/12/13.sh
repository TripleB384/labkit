S_TITLE='Check the server'\''s limits, load average and CPU stats for your incident report.'
S_CMD='ulimit -u
ulimit -n
uptime
sudo apt install -y sysstat
mpstat 1 1'
S_WHY='Process limits (ulimit) and load average are the first numbers in any slowness report.'
S_DOES='Shows the max user processes and open files, uptime with load averages, and per-CPU stats.'
S_PARTS='ulimit	Show this shell'\''s limits
-u	max number of processes
-n	max open files
uptime	How long the system'\''s been up, plus load averages
sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
install	install the package plus anything it needs
-y	answer yes automatically, no prompt
mpstat	CPU usage stats (from sysstat). '\''1 1'\'' = every 1 second, once'
S_EXPECT='Max processes, then 1024 open files
load average: x, y, z (1, 5, 15 minutes)
mpstat: %usr %sys %idle ...'
S_CHECK=''
