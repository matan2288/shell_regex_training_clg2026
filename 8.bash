
# Write a shell script which displays each command line parameter on a separate line, so that if your script is called foo, the command:

#!/bin/sh
for word in "$@"
do
    echo "$word" | tr ' ' '\n'
done
# for word in $sentence
# do
#     echo $word
# done