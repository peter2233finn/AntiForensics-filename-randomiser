#! /bin/bash

length=-2
prefix=0
while getopts ":p:l:" arg; do
  case $arg in
    p) prefix=$OPTARG;;
    l) length=$OPTARG;;
  esac
done


#TOADD:
#do directories
#do dryrun 


folder="${@: -1}"

errormsg=""
[ ! -d "$folder" ] && errormsg+='Directory does not exist.\n'

recersive=0
for x in $@; do
	[[ "$x" = "-r" ]] && recersive=1 && break
done

ext=1
for x in $@; do
	[[ "$x" = "-e" ]] && ext=0 && break
done

for x in $@; do
	[[ "$x" = "-h" ]] && errormsg="Help menu:\n" && break
done

dir=0
for x in $@; do
	[[ "$x" = "-d" ]] && dir=1 && break
done

dry=1
for x in $@; do
	[[ "$x" = "-x" ]] && dry=0 && break
done

randomizeFile() {
	file="$1"
	folder=$(echo $file | sed 's|[^/]*$||')
 	[ $ext -eq 1 ] && [[ "$file" == *"."* ]] && extention=".$(echo $file | tr '.' ' ' | awk '{print $NF}')"
 	
	overwritealert=1
	random=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c $length )
	fileprefix=$(echo ${file::$prefix})
	newfile="${folder}${fileprefix}${random}${extention}"
		
		# Check to ensure we arent overwriting a file
		if [ -z "$(ls "$newfile" 2> /dev/null)" ]; then
			[ $dry -eq 0 ] && mv -v "${file}" "${newfile}"
			[ $dry -eq 1 ] && echo "mv -v \"${file}\" \"${newfile}\""
		else
			echo "# SKIPPING: mv '${*}/${file}' '${newfile}' as destionation file already exists "
		fi

}

randomizedir() {
	echo "# randomizing the filenames in directory: $*"

	ls -Ap "$1" | grep -v '/' | while read f; do
		randomizeFile "$1/$f"
	done
}

[ $length -le 0 ] && errormsg+="Please set the length to above 0\n"

if [ ! -z "$errormsg" ]; then
	printf "$errormsg"
	printf "\nUsage: ./program.sh -l (new length of files) -p (prefix of files) directory\n
optional:
-e ignore extentions
-r Do recersive - this will ignore folder names
-d include directories - this will do all directories recersivly
-x execute. skip the dry run - THIS WILL MODIFY FILES AND FOLDERS\n"a
	exit 1
fi

if [ $recersive -eq 1 ]; then
	find "$folder" -type d | while read f; do
		randomizedir "$f"
	done
else
	randomizedir "$folder"
fi

if [ $dir -eq 1 ]; then
	find "$folder" -type d -printf '%d\t%p\n' | sort -rn | cut -f2- |head -n -1 | while read d; do
		#echo $d
		randomizeFile "$d"
	done
fi


[user@Tnet tmp]$ vim file.sh 
[user@Tnet tmp]$ vim file.sh 
[user@Tnet tmp]$ cat file.sh 
#! /bin/bash

length=-2
prefix=0
while getopts ":p:l:" arg; do
  case $arg in
    p) prefix=$OPTARG;;
    l) length=$OPTARG;;
  esac
done


folder="${@: -1}"

errormsg=""
[ ! -d "$folder" ] && errormsg+='Directory does not exist.\n'

recersive=0
for x in $@; do
	[[ "$x" = "-r" ]] && recersive=1 && break
done

ext=1
for x in $@; do
	[[ "$x" = "-e" ]] && ext=0 && break
done

for x in $@; do
	[[ "$x" = "-h" ]] && errormsg="Help menu:\n" && break
done

dir=0
for x in $@; do
	[[ "$x" = "-d" ]] && dir=1 && break
done

dry=1
for x in $@; do
	[[ "$x" = "-x" ]] && dry=0 && break
done

randomizeFile() {
	file="$1"
	folder=$(echo $file | sed 's|[^/]*$||')
 	[ $ext -eq 1 ] && [[ "$file" == *"."* ]] && extention=".$(echo $file | tr '.' ' ' | awk '{print $NF}')"
 	
	overwritealert=1
	random=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c $length )
	fileprefix=$(echo ${file::$prefix})
	newfile="${folder}${fileprefix}${random}${extention}"
		
		# Check to ensure we arent overwriting a file
		if [ -z "$(ls "$newfile" 2> /dev/null)" ]; then
			[ $dry -eq 0 ] && mv -v "${file}" "${newfile}"
			[ $dry -eq 1 ] && echo "mv -v \"${file}\" \"${newfile}\""
		else
			echo "# SKIPPING: mv '${*}/${file}' '${newfile}' as destionation file already exists "
		fi

}

randomizedir() {
	echo "# randomizing the filenames in directory: $*"

	ls -Ap "$1" | grep -v '/' | while read f; do
		randomizeFile "$1/$f"
	done
}

[[ ! "$length" =~ ^-?[0-9]+$ ]] && errormsg+="Please set the length to above 0\n"
[ $length -le 0 ] && errormsg+="Please set the length to above 0\n"

if [ ! -z "$errormsg" ]; then
	printf "$errormsg"
	printf "\nUsage: ./program.sh -l (new length of files) -p (prefix of files) directory\n
optional:
-e ignore extentions
-r Do recursive - this will ignore folder names
-d include directories - this will do all directories recersivly
-x execute. skip the dry run - THIS WILL MODIFY FILES AND FOLDERS\n"a
	exit 1
fi

if [ $recersive -eq 1 ]; then
	find "$folder" -type d | while read f; do
		randomizedir "$f"
	done
else
	randomizedir "$folder"
fi

if [ $dir -eq 1 ]; then
	find "$folder" -type d -printf '%d\t%p\n' | sort -rn | cut -f2- |head -n -1 | while read d; do
		#echo $d
		randomizeFile "$d"
	done
fi
