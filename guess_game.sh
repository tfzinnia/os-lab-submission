

r=$(( RANDOM % 20 + 1 ))
a=0
g=0
until [ $g -eq $r ]; do
	read -p "Make a Guess : " g
	a=$(( a + 1 ))
	if [ $g -eq $r ]; then
		echo Correct Guess
		echo Attems : $a
		exit 1
	elif [ $g -gt $r ]; then
		echo Too High
	else
		echo Too Low
	fi
done