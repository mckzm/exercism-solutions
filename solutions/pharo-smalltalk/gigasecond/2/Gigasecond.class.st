"
I turn the string representation of a date and time into a DateAndTime object,
and add a gigasecond to it.
"
Class {
	#name : 'Gigasecond',
	#superclass : 'Object',
	#category : 'Exercise@Gigasecond',
	#package : 'Exercise@Gigasecond'
}

{ #category : 'adding' }
Gigasecond >> addMoment: dateAndTimeString [
	| dt |
	dt := dateAndTimeString asDateAndTime + 1000000000 seconds.
	^ self formatWithoutOffset: dt
]

{ #category : 'formatting' }
Gigasecond >> formatWithoutOffset: dt [
	^ dt asString first: 19
]
