S_TITLE='Priya wants every new hire to get a welcome note. Add it to the template, then create Dev'\''s account.'
S_CMD='echo "Welcome to Pool Pros" | sudo tee /etc/skel/WELCOME.txt
sudo useradd -m dpatel
sudo ls -a /home/dpatel'
S_WHY='Anything you drop in /etc/skel shows up in every NEW user'\''s home. Existing users don'\''t get it.'
S_DOES='Adds a welcome file to the template, creates dpatel, and lists his home folder.'
S_PARTS='echo	Print text
|	pipe: send the output of the left command into the next one
sudo	Run the rest as root (admin)
tee	Show output on screen AND save it to a file
/etc/skel/WELCOME.txt	template copied into every new home folder
useradd	Create a user account
-m	make a home folder
ls	List files
-a	show hidden files too'
S_EXPECT='.  ..  .bash_logout  .bashrc  .profile  WELCOME.txt'
S_CHECK='sudo test -f /home/dpatel/WELCOME.txt'
