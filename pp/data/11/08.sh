S_TITLE='Ana'\''s on vacation next week. Lock her account, check it, then unlock it when she'\''s back.'
S_CMD='sudo passwd -l areyes
sudo passwd -S areyes
sudo grep areyes /etc/shadow | cut -c1-12
sudo passwd -u areyes
sudo passwd -S areyes'
S_WHY='Locking keeps the account and files but blocks the password. It'\''s the right move for vacations or investigations.'
S_DOES='Locks Ana, shows status L, shows the ! added in /etc/shadow, unlocks her, and shows status P.'
S_PARTS='sudo	Run the rest as root (admin)
passwd	Set a password or change account lock state
-l	lock the password
-S	show status (L = locked, P = usable)
grep	Search text for lines matching a pattern
areyes	the pattern to search for
/etc/shadow	password hashes (root only)
|	pipe: send the output of the left command into the next one
cut	Cut out columns or characters from each line
-c1-12	which character positions to keep → 1-12
-u	unlock it'
S_EXPECT='areyes L ...  (L = locked)
areyes:!$y$j  (the ! blocks the password)
areyes P ...  (P = usable password)'
S_CHECK='sudo passwd -S areyes | awk '\''{exit !($2=="P")}'\'''
