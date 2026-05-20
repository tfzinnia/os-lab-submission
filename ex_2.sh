
file="todo.txt"

case $1 in
add)
echo [ ] $2 >> $file
echo task added: $2
;;
list)
nl -w2 -s '. '$file
;;
done)
sed -i "${2}s/\[ \]/[x]/" $file
echo nice job
;;
clear)
> $file
echo file cleared
;;

search)
grep -n $2 $file
;;
*)
echo wrong arg
;;

esac