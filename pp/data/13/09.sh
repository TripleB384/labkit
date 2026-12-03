S_TITLE='Put Jordan'\''s landing page live.'
S_CMD='ls /etc/nginx/sites-enabled
echo "<h1>Pool Pros on nginx</h1>" | sudo tee /var/www/html/index.html
curl -s localhost'
S_WHY='/var/www/html is nginx'\''s default web folder on Ubuntu.'
S_DOES='Shows the enabled site, replaces the homepage, and fetches it.'
S_PARTS='ls	List files
/etc/nginx/sites-enabled	nginx'\''s config folder
echo	Print text
|	pipe: send the output of the left command into the next one
sudo	Run the rest as root (admin)
tee	Show output on screen AND save it to a file
/var/www/html/index.html	where nginx serves web pages from
curl	Fetch a web address from the terminal
-s	silent: no progress bar'
S_EXPECT='default
<h1>Pool Pros on nginx</h1>'
S_CHECK='curl -s localhost | grep -q '\''Pool Pros'\'''
