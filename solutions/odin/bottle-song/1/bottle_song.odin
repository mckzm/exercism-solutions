package bottle_song

import "core:fmt"

BOTTLE_NUMERALS : [11]string = {
    "no",
    "one",
    "two",
    "three",
    "four",
    "five",
    "six",
    "seven",
    "eight",
    "nine",
    "ten",
}

TWO_FIRST_LINES :: "%s green %s hanging on the wall,"
THIRD_LINE :: "And if one green bottle should accidentally fall,"
LAST_LINE :: "There'll be %s green %s hanging on the wall."
VERSE_SEP :: ""


recite :: proc(start_bottles, take_down: int) -> []string {
    song := make([dynamic]string)
    last_bottle := start_bottles - take_down
    
    for i := start_bottles; i > last_bottle; i -= 1 {
        lc := BOTTLE_NUMERALS[i]
        uc := capitalise(lc)
        maybe_pl := pluralise(i)
        nxt := BOTTLE_NUMERALS[i - 1]
        maybe_pl_nxt := pluralise(i - 1)
        
        for _ in 0..<2 do append(&song, fmt.aprintf(TWO_FIRST_LINES, uc, maybe_pl))
        append(&song, THIRD_LINE)
        append(&song, fmt.aprintf(LAST_LINE, nxt, maybe_pl_nxt))
        if i != last_bottle + 1 do append(&song, VERSE_SEP)

    }

    return song[:]
}

pluralise :: proc(i: int) -> string {
     return i == 1 ? "bottle" : "bottles"
}

capitalise :: proc(s: string) -> string {
	bytes := make([]byte, len(s))
	copy(bytes, s)
	bytes[0] &= ~byte(0x20)
    
	return string(bytes)
}
