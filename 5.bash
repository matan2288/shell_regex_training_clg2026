# See page 107 should be replaced by See <a href="#p107">page 107</a>

See page 107
see page 5

# sed -r 's/See page ([0-9]+)/See <a href="#p\1">page \1<\/a>/g'
