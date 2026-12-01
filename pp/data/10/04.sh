S_TITLE='Archive a copy of the website, and rename the temp cache file so it'\''s clearly old.'
S_CMD='cp -r projects/web archive/web-copy
ls archive/web-copy
mv projects/old/cache.tmp projects/old/cache.old
ls projects/old'
S_WHY='cp needs -r to copy a folder. mv is both '\''move'\'' and '\''rename'\'' in Linux, there is no rename command for single files.'
S_DOES='Copies the whole web folder into the archive, then renames cache.tmp to cache.old.'
S_PARTS='cp	Copy files
-r	recursive: copy a folder and everything inside
ls	List files
mv	Move or rename'
S_EXPECT='The 5 web files copied.
Then cache.tmp is now cache.old.'
S_CHECK='[ -f ~/linuxlab2/archive/web-copy/index.html ] && [ -f ~/linuxlab2/projects/old/cache.old ] && [ ! -e ~/linuxlab2/projects/old/cache.tmp ]'
