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

{ #category : 'accessing' }
MediStop class >> current [

	^ current ifNil: [ self new ]
]

{ #category : 'testing' }
MediStop >> needsParenthesis [

	^ false
]
