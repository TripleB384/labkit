S_TITLE='Dana asks what'\''s hogging space. Find files over 1 MB, then anything not touched in a month.'
S_CMD='find projects -size +1M
find projects -mtime +30'
S_WHY='Space problems are a daily admin task. +1M means MORE than 1 MB, +30 means MORE than 30 days.'
S_DOES='Lists files over 1 MB, then files last modified more than 30 days ago.'
S_PARTS='find	Search for files live on disk
projects	where to start searching
-size +1M	match by size (+1M = bigger than 1 MB)
-mtime +30	match by days since modified (+30 = more than 30)'
S_EXPECT='video-promo.mp4 and backup-2025.tar
Then: backup-2025.tar and notes.txt.bak'
S_CHECK=''
