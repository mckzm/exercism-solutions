Class {
	#name : 'ResistorColorDuo',
	#superclass : 'Object',
	#instVars : [
		'bandColors'
	],
	#category : 'Exercise@ResistorColorDuo',
	#package : 'Exercise@ResistorColorDuo'
}

{ #category : 'as yet unclassified' }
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

{ #category : 'as yet unclassified' }
ResistorColorDuo >> valueWithColors: colors [
	^ ('' join: 
		((colors first: 2) collect: [
			:color | self getResistanceValueFor: color
			])
		) asInteger
]
