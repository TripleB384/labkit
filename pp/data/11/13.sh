S_TITLE='Marcus asks how to tell real people from system accounts. Use the UID ranges.'
S_CMD='awk -F: '\''$3>=1000 && $3<65000 {print $1, $3}'\'' /etc/passwd
awk -F: '\''$3<1000 {print $1}'\'' /etc/passwd | head -5
grep -E "^UID_MIN|^UID_MAX" /etc/login.defs'
S_WHY='Exam questions love '\''is this a system account or a user?'\'' The UID answers it.'
S_DOES='Prints users with UID 1000+, then system accounts under 1000, then the limits from /etc/login.defs.'
S_PARTS='awk	Column tool and mini language: splits lines into fields $1, $2 ...
-F:	field separator: what splits the columns → :
'\''$3>=1000 && $3<65000 {print $1, $3}'\''	the awk program: $1, $2 ... = column 1, column 2 ...; $3 = the UID column; print = output these
/etc/passwd	the user account list
'\''$3<1000 {print $1}'\''	the awk program: $1, $2 ... = column 1, column 2 ...; print = output these
|	pipe: send the output of the left command into the next one
head	Show the first lines of a file (default 10)
-5	show the first 5 lines
grep	Search text for lines matching a pattern
-E	extended regex (lets | mean OR)
"^UID_MIN|^UID_MAX"	the pattern to search for; ^ = start of line; | = OR
/etc/login.defs	account defaults like UID ranges'
S_EXPECT='You, areyes, bcarter, cdiaz, dpatel (1000+)
root, daemon, bin, sys, sync ...
UID_MIN 1000
UID_MAX 60000'
S_CHECK=''
