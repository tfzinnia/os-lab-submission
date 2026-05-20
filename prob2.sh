
if [ $# -eq 2 ]; then
n1=$1
n2=$2
else
read -p "enter 1st num " n1
read -p "enter 2nd num " n2
fi
echo $((n1*n2))