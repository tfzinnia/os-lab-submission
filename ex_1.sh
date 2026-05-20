
read -p "Enter username: " user
read -s -p "Enter password: " pass
echo
if grep -q "^$user $pass$" userdata.txt; then
echo Welcome $user
else
echo Error
fi