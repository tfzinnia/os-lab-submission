
filename="text.txt"
IFS=

while read -r line
do
echo line: $line
done< "$filename"