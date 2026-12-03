S_TITLE='Give Ana her temporary password, then peek at how Linux stores it.'
S_CMD='echo '\''areyes:Pool2026!'\'' | sudo chpasswd
sudo grep areyes /etc/shadow | cut -c1-40'
S_WHY='chpasswd sets passwords without a prompt, which is how admins script it. Seeing the hash shows passwords are never stored in plain text.'
S_DOES='Sets Ana'\''s password, then shows the start of her line in /etc/shadow (the hash).'
S_PARTS='echo	Print text
|	pipe: send the output of the left command into the next one
sudo	Run the rest as root (admin)
chpasswd	Set passwords from '\''user:password'\'' lines
grep	Search text for lines matching a pattern
areyes	the pattern to search for
/etc/shadow	password hashes (root only)
cut	Cut out columns or characters from each line
-c1-40	which character positions to keep → 1-40'
S_EXPECT='areyes:$y$j9T$...  ($y$ = yescrypt hash)'
S_CHECK='sudo grep -q '\''^areyes:\$'\'' /etc/shadow'
