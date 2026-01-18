"And"

# Use the standard Unix command tr to process the input stream and produce a ROT-13 encoded output stream. ROT-13 encodes text by moving letters 13 places in the alphabet (A to M or a to m are replaced by characters N to Z or n to z, and N to Z or n to z are replaced by A to M or a to m). For example, the word "And" would be transformed into "Naq" (A is replaced by N, n is replaced by a, and d is replaced by q.
# tr 'A-MN-Za-mn-z' 'N-ZA-Mn-za-m'