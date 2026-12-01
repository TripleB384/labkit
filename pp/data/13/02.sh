S_TITLE='Jordan wants a fun tool for the team chat. Check it out before installing anything.'
S_CMD='apt-cache policy cowsay
apt show cowsay 2>/dev/null | grep -E "^(Package|Version|Depends)"'
S_WHY='Check before you install: what version, and what will it drag in?'
S_DOES='Shows installed vs available version, then the package'\''s name, version and dependencies.'
S_PARTS='apt-cache	Ask apt'\''s package database questions
policy	show the installed and available versions
apt	Ubuntu/Debian package manager (installs software from repos)
show	show a package'\''s details
2>	save only errors to a file
/dev/null	the trash can: anything sent here disappears
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
-E	extended regex (lets | mean OR)
"^(Package|Version|Depends)"	the pattern to search for; ^ = start of line; | = OR'
S_EXPECT='Installed: (none)
Candidate: 3.x
Depends: libtext-charwidth-perl, perl:any'
S_CHECK=''
