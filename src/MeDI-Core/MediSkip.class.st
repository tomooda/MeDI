Class {
	#name : 'MediSkip',
	#superclass : 'MediProcess',
	#classInstVars : [
		'current'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'singleton' }
MediSkip class >> current [

	^ current ifNil: [ current := self new ]
]

{ #category : 'enumerating' }
MediSkip >> acceptableEventsDo: aBlock [

	
]

{ #category : 'testing' }
MediSkip >> acceptsEvent: aMediEvent [

	^ false
]

{ #category : 'testing' }
MediSkip >> needsParenthesis [

	^ false
]
