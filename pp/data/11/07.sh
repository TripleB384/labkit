S_TITLE='Marcus shows you a mistake to never make, using Carla'\''s account. Watch what she loses.'
S_CMD='sudo usermod -G sales cdiaz
id cdiaz'
S_WHY='Seeing the damage once means you'\''ll never forget the -a.'
S_DOES='Sets cdiaz'\''s extra groups to ONLY sales, which silently removes support.'
S_PARTS='sudo	Run the rest as root (admin)
usermod	Change a user account
-G sales	set extra groups (alone = REPLACE them all)
id	Show user ID, group ID and groups'
S_EXPECT='groups=...(cdiaz),...(sales)  (support is GONE)'
S_CHECK='id -nG cdiaz | grep -qw sales && ! id -nG cdiaz | grep -qw support'
