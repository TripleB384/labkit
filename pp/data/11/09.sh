S_TITLE='Company policy: change passwords every 90 days, with a 7-day warning. Ana must change hers at first login.'
S_CMD='sudo chage -M 90 -W 7 areyes
sudo chage -d 0 areyes
sudo chage -l areyes'
S_WHY='Password aging is how companies enforce '\''change your password every 90 days'\''.'
S_DOES='Sets max age 90 and a 7-day warning, forces a change at next login, then lists Ana'\''s aging settings.'
S_PARTS='sudo	Run the rest as root (admin)
chage	Password aging settings for a user
-M 90	max days before the password must change
-W 7	days of warning before it expires
-d 0	set the '\''last changed'\'' date (0 = must change at next login)
-l	list the user'\''s aging settings'
S_EXPECT='Last password change : password must be changed
Maximum number of days ... : 90
Number of days of warning ... : 7'
S_CHECK='sudo chage -l areyes | grep -q '\''Maximum.*: 90'\'''
