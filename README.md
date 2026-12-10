# AntiForensics-filename-randomiser
Randomise file names within folders, while keeping the file extension.

# USAGE:
Mandatory flags:
-p: prefix - how many characters you wish to remain at the start of the file name
-l: new length of files - the extension (like .jpg) will remain the same unless the -e flag is used

Optional flags:
-r: recursive - this will change the name of files in embedded folders. This will not change directory names
-e: ignore extensions - this will remove extensions and randomize the whole file

Examples:
./program.sh -p 0 -l 5 folder - this will make the file names 5 characters
./program.sh -p 0 -l 5 -r folder - this will make the file names 5 characters and work in all directories in the folder
