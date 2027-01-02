# Implement the procedures for Tracks on Tracks on Tracks below.

# 1. generateTrackIds count
#    Return a list of integer track IDs from 1 through count (or {} if count <= 0).
proc generateTrackIds {count} {
    if {$count <= 0} {return {}}
    lseq 1 to $count
}

# 2. formatTrackTitles tracks
#    Return a new list with each lowercase track slug converted to title case.
proc formatTrackTitles {tracks} {
    lmap track $tracks {string totitle $track}
}

# 3. filterActiveTracks tracks counts minExercises
#    Given parallel lists of track slugs and exercise counts, return a list of
#    tracks whose exercise count is at least minExercises.
proc filterActiveTracks {tracks counts minExercises} {
    lfilter track $tracks count $counts {expr {$count >= $minExercises}}
}

# 4. summarizeTrackPairs pairs
#    Given a flat list of alternating track names and exercise counts, return a
#    list of strings formatted as "<track>: <count> exercises".
proc summarizeTrackPairs {pairs} {
    lmap {track count} $pairs {string cat "$track: $count exercises"}
}

# 5. pairTracksWithRanks tracks
#    Given a list of track names, return a list of "#<rank> <track>" strings
#    with 1-based ranks.
proc pairTracksWithRanks {tracks} {
    lmap track $tracks i [lseq [llength $tracks]] {
        string cat "#[expr $i + 1] $track"
    }
}
