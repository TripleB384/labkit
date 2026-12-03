S_TITLE='Ben is on a contract through December 31. Set his account to expire then.'
S_CMD='sudo chage -E 2026-12-31 bcarter
sudo chage -l bcarter | grep "Account expires"'
S_WHY='Contractors leave. An expiry date shuts the account off automatically so nobody forgets.'
S_DOES='Makes the whole account expire on Dec 31, 2026, then shows that line.'
S_PARTS='sudo	Run the rest as root (admin)
chage	Password aging settings for a user
-E 2026-12-31	date the whole account expires
-l	list the user'\''s aging settings
|	pipe: send the output of the left command into the next one
grep	Search text for lines matching a pattern
"Account expires"	the pattern to search for'
S_EXPECT='Account expires : Dec 31, 2026'
S_CHECK='sudo chage -l bcarter | grep -q '\''Dec 31, 2026'\'''
