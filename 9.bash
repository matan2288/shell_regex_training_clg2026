
# Reverse the order of lines in the file given as first parameter and output to stdout
# First
# Second
# Third
# Fourth

# the output should be:

# Fourth
# Third
# Second
# First
#!/bin/sh
cat -n "$1" | sort -nr | sed 's/^[[:space:]]*[0-9]*[[:space:]]*//'