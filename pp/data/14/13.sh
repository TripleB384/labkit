S_TITLE='Rosa says boot feels slow. Check boot time, plus the hostname, clock, DNS and kernel settings.'
S_CMD='systemd-analyze
systemd-analyze blame | head -5
hostnamectl
timedatectl
resolvectl status | head -8
sysctl net.ipv4.ip_forward'
S_WHY='These ctl tools each own one piece of system config. Exam questions name the tool for the job.'
S_DOES='Shows boot time, slowest units, hostname info, time settings, DNS settings, and the IP forwarding setting.'
S_PARTS='systemd-analyze	Boot-time analysis
blame	list units by how long they took to start
|	pipe: send the output of the left command into the next one
head	Show the first lines of a file (default 10)
-5	show the first 5 lines
hostnamectl	Show or set the hostname and OS info
timedatectl	Show time, time zone and NTP sync
resolvectl	Show DNS settings (systemd-resolved)
status	current DNS servers and settings
-8	show the first 8 lines
sysctl	Read or set kernel settings'
S_EXPECT='Startup finished in ...
The slowest services first
Static hostname, OS, Kernel
Time zone, NTP service: active
DNS servers
net.ipv4.ip_forward = 0'
S_CHECK=''
