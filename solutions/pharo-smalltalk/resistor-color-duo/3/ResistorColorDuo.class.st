"
I can tell you what is the two-digit Integer value that corresponds to
the colours of the first two bands a resistor.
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

{ #category : 'computation' }
ResistorColorDuo >> getResistanceValueFor: color [
	^ (bandColors indexOf: color ifAbsent: [
		self error: ('Invalid color: {1}!' format: { color })
		]) - 1
]

{ #category : 'initialization' }
ResistorColorDuo >> initialize [
	bandColors := #(
		'black'
		'brown'
		'red'
		'orange'
		'yellow'
		'green'
		'blue'
		'violet'
		'grey'
		'white'
		)
]

{ #category : 'computation' }
ResistorColorDuo >> valueWithColors: colors [
	^ ('' join: 
		((colors first: 2) collect: [
			:color | self getResistanceValueFor: color
			])
		) asInteger
]
