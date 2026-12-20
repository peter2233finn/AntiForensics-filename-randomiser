# AntiForensics-filename-randomiser
Randomize file names within folders, while keeping the file extension and an optional prefix.

<ins>Filenames are metadata that can leak even when encryption is used. TrueCrypt/VeraCrypt protect data, but depending on the configuration, the OS may cache filenames, sizes, timestamps and directory structure. For example, through .bash_history or Windows system event logs, page files, hibernation files, editor logs and other 3rd party application logs. This may be enough for an examiner to reconstruct activity. Randomizing filenames to random strings increases the cost for an attacker.</ins>


## USAGE:
### Mandatory flags:
-p: prefix - how many characters you wish to remain at the start of the file name
-l: new length of files - the extension (like .jpg) will remain the same unless the -e flag is used

### Optional flags:
-r: recursive - this will change the name of files in embedded folders. This will not change directory names
-e: ignore extensions - this will remove extensions and randomize the whole file
-x: execute. otherwise will print out a runable script for review before user executes it
-d: do directories recursively

### Examples:
To make the file names 5 characters
```
./program.sh -p 0 -l 5 folder
```
To make the file names 10 characters and do this in all directories
```
./program.sh -p 0 -l 10 -r folder
```

Like the previous command, this will make the file names 10 characters, do this in all directories but will keep the first 4 characters of the file name
```
./program.sh -p 4 -l 10 -r folder
```
