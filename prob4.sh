
result=$(echo "3.5+2.2" | bc -l)
echo $result
echo "scale=5;s(30)+c(30)" | bc -l
echo $((3+5))