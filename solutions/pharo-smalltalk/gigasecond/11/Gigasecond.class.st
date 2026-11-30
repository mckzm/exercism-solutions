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
	^ self formatWithoutOffset: aDateAndTimeString asDateAndTime + gigasecond
]

{ #category : 'formatting' }
Gigasecond >> formatWithoutOffset: aDateAndTime [
	^ String streamContents: [ :stream |
		aDateAndTime printYMDOn: stream.
		stream nextPut: $T.
		aDateAndTime printHMSOn: stream ]
]

{ #category : 'initialization' }
Gigasecond >> initialize [
	gigasecond := self class gigasecondDuration
]
