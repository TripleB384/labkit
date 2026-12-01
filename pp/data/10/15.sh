S_TITLE='Find files across the whole server fast with locate, and learn why it can miss brand-new ones.'
S_CMD='sudo apt install -y plocate
sudo updatedb
locate deploy.sh
touch ~/linuxlab2/brandnew.txt
locate brandnew.txt
sudo updatedb
locate brandnew.txt'
S_WHY='locate is instant because it reads a database. The catch: new files don'\''t show up until updatedb runs.'
S_DOES='Installs locate, builds its database, finds deploy.sh, then proves a brand-new file is missing until you update the database.'
S_PARTS='sudo	Run the rest as root (admin)
apt	Ubuntu/Debian package manager (installs software from repos)
install	install the package plus anything it needs
-y	answer yes automatically, no prompt
updatedb	Rebuild the database that locate uses
locate	Find files fast using a database
touch	Create an empty file, or update its timestamp
~/linuxlab2/brandnew.txt	~ = your home folder'
S_EXPECT='Finds deploy.sh.
brandnew.txt is NOT found the first time.
After updatedb it is.'
S_CHECK='command -v locate >/dev/null'
