check_file.sh

if [ $# -eq 0 ]; then
	echo error
	exit 1
fi

if [ -f "$1" ]; then
	if [ -w "$1" ]; then
		echo it is writeable file
	else
		echo it is only readable
	fi
elif [ -d "$1" ]; then
	echo this is a directory
else
	path does not exist
fi