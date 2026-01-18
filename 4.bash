    It was <a href="foo.html"> cold day in April</a>, and the clocks <img src="foo.jpg">were striking thirteen. Winston
    Smith, <i>his</i> chin nuzzled into his <i>breast</i> in an effort to escape the vile wind, slipped
    quickly <blockquote >through</em> the glass doors of Victory Mansions, though not quickly enough
    to prevent a <swirl> of gritty </dust> from entering <along> with him.
    Is anyone there?

# Use the standard Unix command sed to process the input stream and replace all HTML <i> tags by <em> tags, so that for example
# sed -r 's|<(\/?)i([^>]*)>|<\1em\2>|g'



    <i>x</img>foo<i></i>.