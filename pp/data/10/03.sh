S_TITLE='Make an archive folder for this month, organized by year and month.'
S_CMD='mkdir -p archive/2026/oct
ls -R archive'
S_WHY='Without -p, mkdir fails when the parent folder doesn'\''t exist yet.'
S_DOES='Creates archive, then 2026 inside it, then oct inside that, all at once. ls -R lists everything inside, folder by folder.'
S_PARTS='mkdir	Make a folder
-p	make every missing parent folder too
ls	List files
-R	recursive: list subfolders too'
S_EXPECT='archive:
2026
archive/2026:
oct'
S_CHECK='[ -d ~/linuxlab2/archive/2026/oct ]'
