# Write a shell script which takes the name of a Java source file as the first parameter and removes all comments which start with '//' and finish at the end of the line.

#!/bin/sh
sed 's|//.*$||' "$1"