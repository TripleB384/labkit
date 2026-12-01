S_TITLE='Support is being renamed Customer Care. Rename the group, then check who'\''s logged in.'
S_CMD='sudo groupmod -n customer-care support
getent group customer-care
who
w
last -n 5'
S_WHY='Renaming keeps the GID, so all file permissions still work.'
S_DOES='Renames the group, confirms it, and shows who'\''s logged in now and recently.'
S_PARTS='sudo	Run the rest as root (admin)
groupmod	Change a group
-n customer-care	give it a new name
getent	Look up entries in system databases
group	look in the group list
who	Who'\''s logged in
w	Who'\''s logged in and what they'\''re doing
last	Login history
-n 5	only the last 5 entries'
S_EXPECT='customer-care:x:1002:bcarter
Then your session(s) and recent logins.'
S_CHECK='getent group customer-care >/dev/null'
