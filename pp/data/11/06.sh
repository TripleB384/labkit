S_TITLE='Priya: "Ben will also help sales." Add him to sales without kicking him out of support.'
S_CMD='sudo usermod -aG sales bcarter
id bcarter'
S_WHY='This is THE most common account mistake. -a means append.'
S_DOES='Adds bcarter to sales while keeping support.'
S_PARTS='sudo	Run the rest as root (admin)
usermod	Change a user account
-aG sales	-a append (use with -G so you ADD a group); -G set extra groups (alone = REPLACE them all)
id	Show user ID, group ID and groups'
S_EXPECT='groups=...(bcarter),...(support),...(sales)  (kept support, added sales)'
S_CHECK='id -nG bcarter | grep -qw support && id -nG bcarter | grep -qw sales'
