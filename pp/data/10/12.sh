S_TITLE='Jordan says a file "looks weird". Check what each file really is, ignoring the extension.'
S_CMD='file projects/web/index.html projects/web/deploy.sh projects/web/video-promo.mp4 /bin/ls'
S_WHY='Extensions lie. A virus can be named photo.jpg. file reads the actual contents.'
S_DOES='Checks the real type of 4 files: a web page, a script, a fake video, and the ls program itself.'
S_PARTS='file	Identify what a file really is by its contents'
S_EXPECT='ASCII text
Bourne-Again shell script ... executable
data
ELF 64-bit LSB pie executable ...'
S_CHECK=''
