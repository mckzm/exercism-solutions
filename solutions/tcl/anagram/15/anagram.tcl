proc findAnagrams {subject candidates} {
    set sortChars {{str} {lsort [split $str {}]}}

    set lcSubj [string tolower $subject]
    set subjLen [string length $lcSubj]
    set sorted [apply $sortChars $lcSubj]

    return [lmap candidate $candidates {
        set lcCand [string tolower $candidate]

        expr {
            [string length $lcCand] == $subjLen
            && ($lcCand ne $lcSubj)
            && ([apply $sortChars $lcCand] eq $sorted)
            ? $candidate
            : [continue]
            }
    }]
}
