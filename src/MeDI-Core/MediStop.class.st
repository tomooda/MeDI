Class {
	#name : 'MediStop',
	#superclass : 'MediProcess',
	#classInstVars : [
		'current'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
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

{ #category : 'processing' }
MediStop >> afterEvent: aMediEvent do: aBlock [

	
]

{ #category : 'testing' }
MediStop >> isRedex [

	^ false
]

{ #category : 'testing' }
MediStop >> isSkipOrStop [

	^ true
]

{ #category : 'testing' }
MediStop >> isStop [

	^ true
]

{ #category : 'testing' }
MediStop >> needsParenthesis [

	^ false
]

{ #category : 'printing' }
MediStop >> printOn: aStream [

	aStream nextPutAll: 'STOP'
]

{ #category : 'evaluating' }
MediStop >> reduceWith: aMediNamespace [

	
]
