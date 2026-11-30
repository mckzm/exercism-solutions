"
I can add a gigasecond to a date and time specification.
"
Class {
	#name : 'Gigasecond',
	#superclass : 'Object',
	#category : 'Exercise@Gigasecond',
	#package : 'Exercise@Gigasecond'
}

{ #category : 'adding' }
Gigasecond >> addMoment: aDateAndTimeString [
	| dt |
	dt := aDateAndTimeString asDateAndTime + 1000000000 seconds.
	^ self formatWithoutOffset: dt
]

{ #category : 'formatting' }
Gigasecond >> formatWithoutOffset: dt [
	^ dt asString first: 19
]
