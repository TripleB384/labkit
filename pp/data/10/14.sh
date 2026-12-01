S_TITLE='Dana asks what changed between the old and new website configs. Compare them three ways.'
S_CMD='diff configs/site-v1.conf configs/site-v2.conf
sdiff configs/site-v1.conf configs/site-v2.conf
diff -u configs/site-v1.conf configs/site-v2.conf'
S_WHY='Config changes break servers. Knowing exactly what changed is step one of fixing it.'
S_DOES='Compares the two config versions three ways: classic diff, side by side, and unified (+/-) format.'
S_PARTS='diff	Show the lines that differ between two files
sdiff	Show two files side by side (| = changed, > = added)
-u	unified format (- old, + new), used for patches'
S_EXPECT='2c2
< listen 80
---
> listen 443
...
sdiff marks changes with | and new lines with >
diff -u shows - and + lines.'
S_CHECK=''
