S_TITLE='Marcus quizzes you: which devices are disks and which are character devices?'
S_CMD='ls -l /dev/null /dev/zero /dev/urandom /dev/tty
lsblk -d -o NAME,TYPE
ls -l /dev/$(lsblk -dn -o NAME | head -1)'
S_WHY='Exam questions show you ls -l output and ask what kind of device it is. The first letter is the answer.'
S_DOES='Lists special devices (c = character), shows your disks, and lists your first disk (b = block).'
S_PARTS='ls	List files
-l	long format: permissions, owner, size, date
/dev/null	the trash can: anything sent here disappears
lsblk	List disks and partitions as a tree
-d	disks only, no partitions
-o NAME,TYPE	choose the columns'
S_EXPECT='crw-rw-rw- ... /dev/null  (c = character)
...
brw-rw---- ... /dev/sda or /dev/vda  (b = block)'
S_CHECK=''
