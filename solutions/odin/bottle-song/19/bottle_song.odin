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

TWO_FIRST_LINES :: "%s green bottle%s hanging on the wall,"
THIRD_LINE :: "And if one green bottle should accidentally fall,"
LAST_LINE :: "There'll be %s green bottle%s hanging on the wall."

recite :: proc(start_bottles, take_down: int) -> []string {
	if start_bottles <= 0 || take_down <= 0 {
		return make([]string, 0, context.temp_allocator)
	}

	song_size := take_down * 5 - 1
	song := make([]string, song_size, context.temp_allocator)
	last_bottle := start_bottles - take_down

	for i, j := start_bottles, 0; i > last_bottle; i, j = i - 1, j + 5 {
		numeral := BOTTLE_NUMERALS[i]
		nxt := strings.to_lower(BOTTLE_NUMERALS[i - 1])
		
		first_line := fmt.tprintf(TWO_FIRST_LINES, numeral, "" if i == 1 else "s")
		last_line := fmt.tprintf(LAST_LINE, nxt, "" if i == 2 else "s")
		
		song[j], song[j + 1] = first_line, first_line
		song[j + 2] = THIRD_LINE
		song[j + 3] = last_line
	}

	return song
}
