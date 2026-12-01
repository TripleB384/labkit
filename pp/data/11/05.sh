S_TITLE='Create both support hires in one go, straight from Priya'\''s CSV.'
S_CMD='grep support newhires.csv | while IFS=, read u name dept; do sudo useradd -m -c "$name" -G "$dept" "$u"; done
getent group support'
S_WHY='Admins script repetitive work. This loop reads the CSV and makes one account per line.'
S_DOES='Finds the support lines, splits each one at the commas into username, name and dept, and runs useradd for each.'
S_PARTS='grep	Search text for lines matching a pattern
support	the pattern to search for
|	pipe: send the output of the left command into the next one
while	Loop: keep going while the next command works
IFS=	save the result in a variable named IFS
read	Read one line into variables
;	then run the next command
do	start of the loop body
sudo	Run the rest as root (admin)
useradd	Create a user account
-m	make a home folder
-c "$name"	comment: the full name
-G "$dept"	extra groups
done	end of the loop
getent	Look up entries in system databases
group	look in the group list'
S_EXPECT='support:x:1002:bcarter,cdiaz'
S_CHECK='id bcarter >/dev/null 2>&1 && id cdiaz >/dev/null 2>&1'
