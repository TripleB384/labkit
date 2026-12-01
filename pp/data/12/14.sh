S_TITLE='Marcus shows you how to see exactly what a program is asking the kernel to do.'
S_CMD='strace -c ls > /dev/null'
S_WHY='When a program fails with no useful error, strace shows exactly what it tried to do.'
S_DOES='Runs ls under strace and prints a summary of every system call it made.'
S_PARTS='strace	Show the system calls a program makes
-c	count them in a summary table
>	save output to a file (overwrites it)
/dev/null	the trash can: anything sent here disappears'
S_EXPECT='A table: % time, calls, syscall (read, openat, write ...)'
S_CHECK=''
