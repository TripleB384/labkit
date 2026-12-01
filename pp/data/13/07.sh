S_TITLE='Jordan prefers vim. Switch the server'\''s default editor.'
S_CMD='update-alternatives --list editor
sudo update-alternatives --config editor'
S_WHY='update-alternatives is how one command name (editor, java, python) points to different installed versions.'
S_DOES='Lists the editor choices, then opens a menu to pick one. Type a number and press Enter.'
S_PARTS='update-alternatives	Pick which program a generic name runs
--list	list the choices
sudo	Run the rest as root (admin)
--config	choose from a menu'
S_EXPECT='A numbered menu: nano, vim.basic ... Type a number and press Enter.'
S_CHECK=''
