

fn="contacts.txt"
add_contact(){
	read -p "Enter name: " na
	read -p "Enter number: " no
	echo $na:$no >> $fn
	echo contact added
}
contacts(){
	read -p "Ask name: " name
	grep -i "^$name:" $fn
}
show_all(){
	cat $fn
}
ext(){
	exit 1
}
while true ; do
	echo 1. Add Contacts "\n" 2. Search "\n" 3. Show all "\n" 4. Exit

	read -p "Enter choice: " c
	case $c in
		1) add_contact ;;
		2) contacts ;;
		3) show_all ;;
		4)  ext ;;
	esac
done