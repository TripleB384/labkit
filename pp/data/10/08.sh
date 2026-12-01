S_TITLE='Find every backup file in the projects folder.'
S_CMD='find projects -name "*.bak"'
S_WHY='Quote the pattern. Without quotes the shell might expand *.bak before find ever sees it.'
S_DOES='Searches projects and everything under it for names ending in .bak.'
S_PARTS='find	Search for files live on disk
projects	where to start searching
-name "*.bak"	match this file name (* = anything)'
S_EXPECT='projects/old/notes.txt.bak
projects/old/draft.txt.bak'
S_CHECK=''
