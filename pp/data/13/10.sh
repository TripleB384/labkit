S_TITLE='Before any config reload, Marcus always tests the config. Do the same.'
S_CMD='sudo nginx -t'
S_WHY='A typo in a config can take the site down on reload. nginx -t catches it first.'
S_DOES='Checks nginx'\''s config files for errors without changing anything.'
S_PARTS='sudo	Run the rest as root (admin)
nginx	The nginx web server program
-t	test the config for errors'
S_EXPECT='syntax is ok
test is successful'
S_CHECK=''
