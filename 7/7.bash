
# Write a shell script which makes a backup copy of every file in the current directory. The name of the backup file should be the name of the original file followed by ".~", so a file called x.all_files should be copied to a file called x.all_files.~.

 # cp *.all_files ./

#!/bin/sh
for all_files in *
do
    echo $all_files
    cp "$all_files" "./${all_files}.~"
done