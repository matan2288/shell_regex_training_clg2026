# Linux Shell Cheatsheet with Regex

## File Navigation & Basic Operations
```bash
# Directory navigation
cd /path/to/directory    # Change directory
pwd                     # Print working directory
ls -la                  # List all files with details
ls -lh                  # Human-readable sizes
ls -t                   # Sort by modification time

# File operations
cp source dest          # Copy file
mv source dest          # Move/rename file
rm -rf dir/             # Remove directory recursively
mkdir -p dir/subdir     # Create nested directories
touch file.txt          # Create empty file or update timestamp
```

### Use Cases Examples:
```bash
# Navigate to project directory and check recent changes
cd ~/projects/myapp && ls -lt | head -5

# Create backup before editing config
cp config.json config.json.backup && ls -la config*

# Organize log files by date
mkdir -p logs/$(date +%Y-%m-%d) && mv *.log logs/$(date +%Y-%m-%d)/

# Find and remove old temp files
find /tmp -name "*.tmp" -mtime +7 -delete

# Update file timestamps to current time (useful for build systems)
touch *.md
```

## Text Processing with Regex

### grep - Pattern Matching
```bash
grep "pattern" file.txt           # Search for literal pattern
grep -i "pattern" file.txt        # Case-insensitive search
grep -r "pattern" dir/            # Recursive search in directory
grep -v "pattern" file.txt        # Invert match (show non-matching lines)
grep -n "pattern" file.txt        # Show line numbers
grep -c "pattern" file.txt        # Print the number of matching lines
grep -E "regex" file.txt          # Extended regex (egrep)
grep -P "perl_regex" file.txt     # Perl-compatible regex
grep -c "pattern" file.txt        # Count matching lines
```

### sed - Stream Editor
```bash
sed 's/old/new/g' file.txt        # Replace all occurrences
sed 's/old/new/2' file.txt        # Replace 2nd occurrence per line
sed '/pattern/d' file.txt         # Delete lines matching pattern
sed '/pattern/p' file.txt         # Print lines matching pattern
sed -n '/start/,/end/p' file.txt  # Print range between patterns
sed 's/^\s*//' file.txt           # Remove leading whitespace
sed 's/\s*$//' file.txt           # Remove trailing whitespace
```

### awk - Text Processing
```bash
awk '{print $1}' file.txt         # Print first field
awk '/pattern/ {print $0}' file.txt  # Print lines matching pattern
awk '$3 > 100 {print $1}' file.txt   # Print field 1 where field 3 > 100
awk 'BEGIN{FS=","} {print $2}' file.csv  # Set field separator to comma
awk '{sum += $1} END {print sum}' file.txt  # Sum column
```

### tr - Translate/Transform Characters
```bash
tr 'a-z' 'A-Z' < file.txt         # Convert lowercase to uppercase
tr 'A-Z' 'a-z' < file.txt         # Convert uppercase to lowercase
tr -d '\n' < file.txt             # Delete newlines (join lines)
tr -d '[:space:]' < file.txt      # Delete all whitespace
tr -s ' ' < file.txt              # Squeeze multiple spaces to single space
tr '[:lower:]' '[:upper:]' < file.txt  # POSIX way to uppercase
tr -c 'a-zA-Z0-9' '_' < file.txt  # Replace non-alphanumeric with underscore
echo "hello world" | tr ' ' '\n'  # Replace spaces with newlines
```

## Regular Expression Patterns

### Basic Regex Metacharacters
```regex
.          # Any single character
^          # Start of line
$          # End of line
*          # Zero or more of preceding
+          # One or more of preceding
?          # Zero or one of preceding
{n}        # Exactly n of preceding
{n,}       # n or more of preceding
{n,m}      # Between n and m of preceding
|          # Alternation (or)
()         # Grouping
[]         # Character class
\          # Escape character (use before metacharacters to match them literally)
@          # Literal "@" character; not a regex operator—used in matching email addresses and similar text
```
# End of Selection
```
## Special Shell Variables

```bash
$0      # Name of the script itself
$1      # First command line argument to the script
$2      # Second command line argument, etc.
$@      # All positional parameters as a list ("$1" "$2" ...)
$*      # All positional parameters as a single word
$#      # Number of positional parameters
$?      # Exit status of last command
$$      # Process ID of the current shell
$!      # PID of the last background command
$_      # Last argument of previous command
$-      # Current options set for the shell
$IFS    # Internal field separator (used for word splitting)
```

**Examples:**
```bash
echo "Script name: $0"
echo "First argument: $1"
echo "All arguments: $@"
echo "Number of args: $#"
echo "PID of this shell: $$"
```


```

### Character Classes
```regex
[abc]      # Any of a, b, or c
[^abc]     # Not a, b, or c
[a-z]      # Any lowercase letter
[A-Z]      # Any uppercase letter
[0-9]      # Any digit
[a-zA-Z0-9] # Alphanumeric
\b         # Word boundary
\s         # Whitespace (space, tab, newline)
\S         # Non-whitespace
\w         # Word character [a-zA-Z0-9_]
\W         # Non-word character
\d         # Digit [0-9]
\D         # Non-digit
\1         # Contents of the first captured group (in replacement patterns)
/g         # Global flag: apply the regex/replacement to all matches in a line (e.g. in sed or perl)
```
# End of Selection
```
# End of Selection
```

### Common Regex Patterns
```regex
^\s*$                       # Empty or whitespace-only lines
^[0-9]+$                    # Numbers only (digits)
^[a-zA-Z]+$                 # Letters only (no digits or special characters)
^[a-zA-Z0-9]+$              # Letters and numbers only (no special characters or spaces)
^[a-zA-Z0-9_]+$             # Letters, numbers, and underscores only (e.g. variable name)
^[a-zA-Z0-9]{4,}$           # Letters and numbers, at least 4 characters

^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$  # Email address
\b\w{5}\b                   # 5-letter words
\d{3}-\d{3}-\d{4}           # US phone number (e.g. 555-123-4567)
\d{4}-\d{2}-\d{2}           # Date YYYY-MM-DD (e.g. 2023-12-31)
\( ... \)                   # Grouping and capturing (e.g. \(ab[0-9]\))
```
# End of Selection
```

## Find Command with Regex
```bash
find . -name "*.txt"              # Find files by name pattern
find . -regex ".*\.txt$"          # Find files using regex
find . -type f -exec grep -l "pattern" {} \;  # Find files containing pattern
find . -mtime -7                 # Files modified in last 7 days
find . -size +1M                 # Files larger than 1MB
```

## Shell Scripting Basics
```bash
#!/bin/bash                 # Shebang
var="value"                 # Variable assignment
echo "$var"                 # Print variable
if [[ $var =~ ^[0-9]+$ ]]; then  # Regex test in condition
    echo "Numeric"
fi

for file in *.txt; do       # Loop over files
    if [[ $file =~ \.log$ ]]; then
        echo "Log file: $file"
    fi
done

# Command substitution with regex
count=$(grep -c "error" *.log)
files=$(find . -regex ".*\.(txt|log)$")
```

## Useful One-Liners
```bash
# Remove duplicate lines
sort file.txt | uniq

# Count words
wc -w file.txt
wc -l file.txt # Count number of lines that contain the pattern

# Show unique IP addresses from log
grep -oE "\b([0-9]{1,3}\.){3}[0-9]{1,3}\b" access.log | sort | uniq -c | sort -nr

# Extract email addresses
grep -oE "\b[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}\b" file.txt

# Find and replace in multiple files
find . -name "*.txt" -exec sed -i 's/old/new/g' {} \;

# Validate phone numbers
echo "123-456-7890" | grep -E "^\d{3}-\d{3}-\d{4}$"

# Remove HTML tags
sed 's/<[^>]*>//g' file.html

# Extract URLs
grep -oE 'https?://[^\s<>"{}|\\^`[\]]+' file.txt
```

## Redirection & Pipes
```bash
command > file.txt          # Redirect stdout to file
command >> file.txt         # Append stdout to file
command 2> error.log        # Redirect stderr
command 2>&1                # Redirect stderr to stdout
command | grep "pattern"    # Pipe output to grep
command | head -n 10        # First 10 lines
command | tail -n 10        # Last 10 lines
command | sort | uniq       # Sort and remove duplicates
```

This cheatsheet covers the most commonly used shell commands with regex patterns. Practice with the examples in your bash files to get comfortable with these patterns!
