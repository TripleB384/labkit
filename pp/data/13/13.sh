S_TITLE='Bonus reading: the same jobs on Red Hat and SUSE servers, which other clients use.'
S_CMD='# RHEL / Rocky / Fedora
sudo dnf install httpd
rpm -qf /usr/sbin/httpd
sudo dnf install httpd --exclude=kernel*
# openSUSE
sudo zypper install apache2
sudo zypper addlock kernel-default'
S_WHY='The exam asks about RHEL and SUSE too, even if you practice on Ubuntu.'
S_DOES='Nothing to run. Read how the same jobs look with dnf, rpm and zypper.'
S_PARTS='sudo	Run the rest as root (admin)
dnf	Package manager on Red Hat / Rocky / Fedora
install	install a package
rpm	Low-level Red Hat package tool
-qf	query which package owns a file
--exclude=kernel*	skip packages matching this name
zypper	Package manager on openSUSE
addlock	lock a package so it isn'\''t updated'
S_EXPECT='Nothing to run on Ubuntu.'
S_CHECK=''
