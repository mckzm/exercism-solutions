# Implement the procedures for Template Escaper below.
#
# Use `proc` to define each procedure and choose between braces `{}` (literal
# grouping) and double quotes `""` (grouping with substitution) to control how
# Tcl evaluates each result.

# 1. literalTemplate
#    Takes no arguments and returns the literal template string:
#    Hello, $user! Run [status] for details.
proc literalTemplate {} {
    return {Hello, $user! Run [status] for details.}
}

# 2. formatGreeting name
#    Takes a name and returns:
#    Hello, <name>! Your name has <length> characters.
proc formatGreeting {name} {
    return "Hello, $name! Your name has [string length $name] characters."
}

# 3. backupFilename prefix
#    Takes a file prefix and returns "<prefix>_backup.txt".
proc backupFilename {prefix} {
    return "${prefix}_backup.txt"
}

# 4. formatReceipt item price
#    Takes an item name and a price, and returns a two-line receipt:
#    Item: "<item>"
#    Cost:<TAB>$<price> [paid]
proc formatReceipt {item price} {
    return "Item: \"$item\"\nCost:\t\$$price \[paid\]"
}

# 5. formatBadge label
#    Takes a label and returns "[<UPPERCASE_LABEL>]".
proc formatBadge {label} {
    return "\[[string toupper $label]\]"
}
