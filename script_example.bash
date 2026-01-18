#!/bin/sh
echo The home directory is $HOME
echo The command name is $0
echo The parameters are:
for p in $*
do
    echo $p
done

# Run the script sh ./script_example.bash
# OR
# Rename mv script_example.bash script.sh
# Give admin credentials and make it executable chmod +x script_example.bash
# Run it ./script_example.sh