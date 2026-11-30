"
I can add a gigasecond to a date and time specification.
"
Class {
	#name : 'Gigasecond',
	#superclass : 'Object',
	#instVars : [
		'gigasecond'
	],
	#classVars : [
		'GigasecondDuration'
	],
	#category : 'Exercise@Gigasecond',
	#package : 'Exercise@Gigasecond'
}

{ #category : 'class initialization' }
Gigasecond class >> gigasecondDuration [
	^ GigasecondDuration ifNil: [ GigasecondDuration := 1000000000 seconds ]
]

{ #category : 'adding' }
Gigasecond >> addMoment: aDateAndTimeString [
	| dt |
	dt := aDateAndTimeString asDateAndTime + gigasecond.
	^ self formatWithoutOffset: dt
]

{ #category : 'formatting' }
Gigasecond >> formatWithoutOffset: dt [
	^ dt asString first: 19
]

{ #category : 'initialization' }
Gigasecond >> initialize [
	gigasecond := self class gigasecondDuration
]
