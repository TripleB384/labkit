S_TITLE='Find where this server gets its software, and which security keys it trusts.'
S_CMD='ls /etc/apt/sources.list /etc/apt/sources.list.d/
ls /etc/apt/keyrings /usr/share/keyrings 2>/dev/null
grep -rh "^deb \|^URIs" /etc/apt/sources.list /etc/apt/sources.list.d/ 2>/dev/null | head -3'
S_WHY='Adding a third-party repo means adding its source line AND its GPG key. Know where both live.'
S_DOES='Lists the repo files, the trusted key files, and the first few repo lines.'
S_PARTS='ls	List files
/etc/apt/sources.list	apt'\''s settings, repos and keys
2>	save only errors to a file
/dev/null	the trash can: anything sent here disappears
grep	Search text for lines matching a pattern
-rh	-r search inside folders; -h hide file names in the output
"^deb \|^URIs"	the pattern to search for; ^ = start of line; | = OR
|	pipe: send the output of the left command into the next one
head	Show the first lines of a file (default 10)
-3	show the first 3 lines'
S_EXPECT='The repo list files
Key files (.gpg / .asc)
deb http://... ubuntu ... main restricted  (or URIs: ... on 24.04)'
S_CHECK=''
