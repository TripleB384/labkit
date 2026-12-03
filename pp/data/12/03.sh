S_TITLE='Who launched the app? Look at the process family tree.'
S_CMD='pstree -p $$ | head -5
echo $$'
S_WHY='Knowing the parent tells you who started a process, and who you'\''d need to fix for a zombie.'
S_DOES='Draws the process tree under your shell, then prints your shell'\''s PID ($$).'
S_PARTS='pstree	Show processes as a family tree
-p	show PIDs
$$	PID of this shell
|	pipe: send the output of the left command into the next one
head	Show the first lines of a file (default 10)
-5	show the first 5 lines
echo	Print text'
S_EXPECT='bash(1200)─┬─poolapp.sh(1234)───sleep(...)
$$ = your shell'\''s PID, the same as the PPID above.'
S_CHECK=''
