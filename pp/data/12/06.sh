S_TITLE='Lower its priority even more. Then try to raise it again without sudo, and see why you can'\''t.'
S_CMD='renice -n 15 -p $(pgrep cpuhog)
renice -n 5 -p $(pgrep cpuhog)
sudo renice -n -5 -p $(pgrep cpuhog)'
S_WHY='Users can only lower their own priority. Raising it (a negative or smaller number) needs root.'
S_DOES='Lowers it to 15, fails to raise it back to 5 without sudo, then sets -5 with sudo.'
S_PARTS='renice	Change a running process'\''s priority
-n 15	new nice value
-p $(pgrep cpuhog)	process ID
-n 5	new nice value
sudo	Run the rest as root (admin)
-n -5	new nice value'
S_EXPECT='old priority 10, new priority 15
renice: failed to set priority ...: Permission denied
old priority 15, new priority -5'
S_CHECK='ps -o ni= -p "$(pgrep -x cpuhog.sh | head -1)" | grep -q -- '\''-5'\'''
