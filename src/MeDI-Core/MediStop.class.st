Class {
	#name : 'MediStop',
	#superclass : 'MediProcess',
	#classInstVars : [
		'current'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'singleton' }
MediStop class >> current [

	^ current ifNil: [ current := self new ]
]

{ #category : 'enumerating' }
MediStop >> acceptableEventsDo: aBlock [

	
]

{ #category : 'testing' }
MediStop >> acceptsEvent: aMediEvent [

	^ false
]

{ #category : 'testing' }
MediStop >> needsParenthesis [

	^ false
]
