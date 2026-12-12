proc findAnagrams {subject candidates} {
    set sortChars {{str} {lsort [split $str {}]}}

    set lcSubj [string tolower $subject]
    set subjLen [string length $lcSubj]
    set key [apply $sortChars $lcSubj]

    set matches [list]
    foreach candidate $candidates {
        set lcCand [string tolower $candidate]

        if {
            [string length $lcCand] == $subjLen
            && ($lcCand ne $lcSubj)
            && ([apply $sortChars $lcCand] eq $key)
        } {
            lappend matches $candidate
        }
    }

    return $matches
}
