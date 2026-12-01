package bottle_song

import "core:fmt"
import "core:strings"

BOTTLE_NUMERALS := [11]string{
	"no",
	"One",
	"Two",
	"Three",
	"Four",
	"Five",
	"Six",
	"Seven",
	"Eight",
	"Nine",
	"Ten",
}

TWO_FIRST_LINES :: "%s green %s hanging on the wall,"
THIRD_LINE :: "And if one green bottle should accidentally fall,"
LAST_LINE :: "There'll be %s green %s hanging on the wall."

recite :: proc(start_bottles, take_down: int) -> []string {
	if start_bottles <= 0 || take_down <= 0 {
		return make([]string, 0)
	}

	song_size := take_down * 5 - 1
	song := make([]string, song_size)
	last_bottle := start_bottles - take_down

	for i, j := start_bottles, 0; i > last_bottle; i, j = i - 1, j + 5 {
        numeral := BOTTLE_NUMERALS[i]
		maybe_pl := pluralise(i)
		nxt := strings.to_lower(BOTTLE_NUMERALS[i - 1])
		maybe_pl_nxt := pluralise(i - 1)
        first_line := fmt.tprintf(TWO_FIRST_LINES, numeral, maybe_pl)
        
		song[j], song[j + 1] = first_line, first_line
		song[j + 2] = THIRD_LINE
		song[j + 3] = fmt.tprintf(LAST_LINE, nxt, maybe_pl_nxt)
	}

	return song
}

pluralise :: proc(i: int) -> string {
	return i == 1 ? "bottle" : "bottles"
}
