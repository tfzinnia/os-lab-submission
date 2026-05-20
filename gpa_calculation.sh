

read -p "Enter mark sub1: " s1
read -p "Enter mark sub2: " s2
read -p "Enter mark sub3: " s3
sum=$((s1+s2+s3))
avg=$(echo "scale=4; $sum / 3" | bc -l)
echo $avg
if (( $(echo " $avg >= 80 " | bc -l ) )); then
echo A+
elif(( $(echo " $avg >= 60 " | bc -l ) )); then
echo B
else
echo fail
fi