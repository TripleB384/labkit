S_TITLE='Freeze it so upgrades skip it, then unfreeze it.'
S_CMD='sudo apt-mark hold cowsay
apt-mark showhold
sudo apt-mark unhold cowsay'
S_WHY='Holding stops an upgrade from breaking something that works. Common for kernels and databases.'
S_DOES='Holds cowsay, lists held packages, then releases it.'
S_PARTS='sudo	Run the rest as root (admin)
apt-mark	Mark packages in apt
hold	freeze it so upgrades skip it
showhold	list frozen packages
unhold	let upgrades touch it again'
S_EXPECT='cowsay set on hold.
cowsay
Canceled hold on cowsay.'
S_CHECK='! apt-mark showhold | grep -q cowsay'
