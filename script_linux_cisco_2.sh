#!/bin/bash
dd if=/dev/zero of=/tmp/swapex bs=1M count=50 # Create a 50MB file filled with zeros
cd ~/Documents # Change to the Documents directory
mv people.csv Work # Move a file to a directory keeping its original name
ls Work # Confirm the file was moved successfully
mv numbers.txt letters.txt alpha.txt School # Move multiple files to a destination directory
mv animals.txt zoo.txt # Rename a file by moving it within the same directory
cd ~/Documents # Change to the Documents directory
rm linux.txt # Delete a regular file permanently
rm -r Work # Delete a directory and all its contents recursively
cd ~/Documents # Change to the Documents directory
cp /etc/passwd . # Copy the passwd file to the current directory
grep sysadmin passwd # Search for lines containing the pattern 'sysadmin' in the passwd file
# --- Section 11.6: Basic Patterns and Anchors ---
cd ~/Documents # Change to the Documents directory
grep 'root' passwd # Find all lines containing 'root' anywhere in the file
grep '^root' /etc/passwd # Match lines that START with 'root' using ^ anchor
cat alpha-first.txt # Display the contents of alpha-first.txt
grep 'r$' alpha-first.txt # Match lines that END with 'r' using $ anchor

cat red.txt # Display the contents of red.txt
grep 'r..f' red.txt # Match 'r', followed by exactly two characters, then 'f'
grep 'r..d' red.txt # Match 4-letter words starting with 'r' and ending with 'd'
grep '....' red.txt # Match lines containing at least 4 characters
grep 'r..t' /etc/passwd # Find lines containing 'r', two characters, and 't' in passwd
cat profile.txt # Display the contents of profile.txt
grep '[0-9]' profile.txt # Match any lines containing at least one digit (0 to 9)
grep '[^0-9]' profile.txt # Match lines containing non-numeric characters (negation)
grep '[.]' profile.txt # Match lines containing a literal dot character

grep 're*d' red.txt # Match 'r', followed by zero or more 'e's, then 'd'
grep 'r[oe]*d' red.txt # Match 'r', followed by zero or more 'o's or 'e's, then 'd'
grep 'ee*' red.txt # Match lines containing at least one 'e' (e followed by zero or more e's)
# su - # Switch to root user (Commented out to prevent blocking the script)
shutdown now # Shut down the system immediately
date # Display the current system date and time in UTC
shutdown 01:51 # Schedule a shutdown at a specific time (hh:mm)
shutdown +1 "Goodbye World!" # Schedule a shutdown in 1 minute with a custom broadcast message
ifconfig # Display active network interfaces and IP addresses
iwconfig # View wireless network interface details
ping -c 4 192.168.1.2 # Send 4 echo requests to check local network connectivity
ping -c 4 192.168.1.3 # Example of a failed ping (Destination Host Unreachable)
exit #it use exit to log out from the root account and return to the normal user
ps # List processes running in the current terminal session
ps -e # Display all running processes on the entire system
ps -ef # View detailed process information, including UID, PPID, and full command arguments
sudo apt-get update # Update the local repository index of available packages
apt-cache search cow # Search for packages containing the keyword 'cow'
sudo apt-get install cowsay -y # Install the cowsay package automatically (-y assumes yes)
cowsay 'NDG Linux Unhatched' # Run cowsay to display a talking cow with custom text
sudo apt-get upgrade -y # Upgrade all installed packages to their newest versions
sudo apt-get purge cowsay -y # Completely remove cowsay along with its configuration files
passwd # Change the current user's password (interactive command)
passwd -S sysadmin # View password status information for user sysadmin
cat food.txt # View the content of food.txt on the terminal
cat food.txt > newfile1.txt # Redirect STDOUT to overwrite or create newfile1.txt
cat newfile1.txt # Verify the content was redirected successfully
echo "Hello" # Print a text string directly to the terminal
echo "I like food." > newfile1.txt # Overwrite newfile1.txt with a new string using >
echo "This food is good." >> newfile1.txt # Append content to the file without overwriting using >>
vi newfile.txt # Open vi to read and modify the file, prepare to pray to the Linux gods because nobody knows how to exit this thing, just a funny comment. ignore it