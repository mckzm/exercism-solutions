package bottle_song

import "core:fmt"
import "core:strings"

BOTTLE_NUMERALS := [11]string{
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

recite :: proc(start_bottles, take_down: int) -> []string {
	if start_bottles <= 0 || take_down <= 0 {
		return make([]string, 0, context.temp_allocator)
	}

	song_size := take_down * 4 + max(0, take_down - 1)
	song := make([]string, song_size, context.temp_allocator)

	idx := 0
	last_bottle := start_bottles - take_down

	for i := start_bottles; i > last_bottle; i -= 1 {
		uc := capitalise(BOTTLE_NUMERALS[i])
		maybe_pl := pluralise(i)
		nxt := BOTTLE_NUMERALS[i-1]
		maybe_pl_nxt := pluralise(i-1)
		first_line := fmt.tprintf(TWO_FIRST_LINES, uc, maybe_pl)
		
        song[idx], song[idx+1] = first_line, first_line
		song[idx+2] = THIRD_LINE
		song[idx+3] = fmt.tprintf(LAST_LINE, nxt, maybe_pl_nxt)

		idx += 5
	}

	return song
}

pluralise :: proc(i: int) -> string {
	return i == 1 ? "bottle" : "bottles"
}

capitalise :: proc(s: string) -> string {
	if len(s) == 0 {
		return ""
	}
    
	bytes := make([]byte, len(s), context.temp_allocator)
	copy(bytes, s)
    
	if bytes[0] >= 'a' && bytes[0] <= 'z' {
		bytes[0] &= ~byte(0x20)
	}
    
	return string(bytes)
}