"
I can tell you what is the two-digit Integer value that corresponds to
the colours of the first two bands of a resistor.
"
Class {
	#name : 'ResistorColorDuo',
	#superclass : 'Object',
	#instVars : [
		'bandColors'
	],
	#category : 'Exercise@ResistorColorDuo',
	#package : 'Exercise@ResistorColorDuo'
}

{ #category : 'initialization' }
ResistorColorDuo >> initialize [
	bandColors := #(
		'black' 'brown' 'red' 'orange' 'yellow'
		'green' 'blue' 'violet' 'grey' 'white'
	)
]

{ #category : 'accessing' }
ResistorColorDuo >> resistanceValueFor: color [
	^ (bandColors
			indexOf: color
			ifAbsent: [ self error: ('Invalid color: {1}!' format: { color }) ]
		) - 1
]

{ #category : 'converting' }
ResistorColorDuo >> valueWithColors: colors [
	^ (colors first: 2) inject: 0 into: [ :acc :color |
			10 * acc + (self resistanceValueFor: color) ]
]
