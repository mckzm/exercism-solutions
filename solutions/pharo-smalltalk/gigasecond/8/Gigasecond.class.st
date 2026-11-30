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
Gigasecond >> formatWithoutOffset: dt [
	| parts |
	parts := { dt year. dt month. dt dayOfMonth. dt hour. dt minute. dt second }
		collect: [ :each | each printString padLeftTo: 2 with: $0].
	^ ($- join: (parts first: 3)) , 'T' , ($: join: (parts allButFirst: 3))
]

{ #category : 'initialization' }
Gigasecond >> initialize [
	gigasecond := self class gigasecondDuration
]
