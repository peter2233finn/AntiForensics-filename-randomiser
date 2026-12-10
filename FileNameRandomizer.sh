#! /bin/bash

length=-2
prefix=-2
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

randomizedir() {
	echo "randomizing the filenames in directory: $*"

	ls -Ap "$*" | grep -v '/' | while read f; do
 [ $ext -eq 1 ] && [[ "$f" == *"."* ]] && extention=".$(echo $f | tr '.' ' ' | awk '{print $NF}')"
 		overwritealert=1
		random=$(head /dev/urandom | tr -dc A-Za-z0-9 | head -c $length )
		fileprefix=$(echo ${f::$prefix})
		newfile="${*}/${fileprefix}${random}${extention}"
		
		# Check to ensure we arent overwriting a file
		if [ -z "$(ls "$newfile" 2> /dev/null)" ]; then
			mv -v "${*}/${f}" "${newfile}"
		else
			echo "NOT DOING: mv '${*}/${f}' '${newfile}' as destionation file already exists"
		fi
	done
}

[ $length -le 0 ] && errormsg+="Please set the length to above 0\n"
[ $prefix -le -1 ] && errormsg+="Please set the prefix to 0 or above\n"

if [ ! -z "$errormsg" ]; then
	printf "$errormsg"
	echo "Usage: ./FileNameRandomizer.sh -l (new length of files) -p (prefix of files) (directory to work on)"
	echo "optional: -e (ignore extentions) -r (Do recersive - this will ignore folder names)"
	exit 1
fi

if [ $recersive -eq 1 ]; then
	find "$folder" -type d | while read f; do
		randomizedir "$f"
	done
else
	randomizedir "$folder"
fi
