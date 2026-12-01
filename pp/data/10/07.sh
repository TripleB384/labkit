S_TITLE='Remove the empty folder nobody uses. Then see what happens when you try a folder that still has files in it.'
S_CMD='rmdir projects/empty
rmdir projects/old'
S_WHY='rmdir is the safe delete: it refuses to remove a folder with anything inside, so you can'\''t wipe data by mistake.'
S_DOES='Removes the empty folder, then tries a full one and gets refused.'
S_PARTS='rmdir	Delete an EMPTY folder'
S_EXPECT='First one works (no output).
rmdir: failed to remove '\''projects/old'\'': Directory not empty'
S_CHECK='[ ! -d ~/linuxlab2/projects/empty ]'
