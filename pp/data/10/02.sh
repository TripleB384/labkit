S_TITLE='Get comfortable moving around: dive into the web folder, then jump back.'
S_CMD='cd projects/web
pwd
cd ../..
cd -
cd ~/linuxlab2'
S_WHY='On the exam you'\''ll get '\''which command returns to the previous directory'\'' questions. You need cd -, cd .., and pwd in your fingers.'
S_DOES='Goes into projects/web, prints where you are, goes up two levels, jumps back with cd -, then returns to the lab folder.'
S_PARTS='cd	Change directory (move to another folder)
pwd	Print the folder you'\''re in
../..	../.. = up two folders
-	go back to the folder you were just in
~/linuxlab2	~ = your home folder'
S_EXPECT='/home/<you>/linuxlab2/projects/web
...then cd - prints that same path again.'
S_CHECK=''
