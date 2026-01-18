# Write a shell script that counts the number of "lines of code" in a Java program. A line of code is basically a statement ending with ";" or "}", so in other words you need to count the number of lines in a file which contain either ";" or "}". The name of the Java source file will be given as the first command-line parameter (i.e. $1), so if your script is called foo, the command:

# shell script שסופר את מספר שורות הקוד ("lines of code")

# foo MyClass.java
# should count the number of lines containing ";" or "}" in the file MyClass.java.

# (Remember that the command-line parameters are accessed using the variable names $1, $2, $3, ... so the name of the file  to process will be given by $1. In the example above, the value of the variable $1 will be the filename MyClass.java)

# Enter your solution (the commands that the script called foo will contain) below:

#!/bin/sh
count=$(grep -E -c '}|;' MyClass.java)
echo $count