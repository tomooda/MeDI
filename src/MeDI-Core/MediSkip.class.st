Class {
	#name : 'MediSkip',
	#superclass : 'MediProcess',
	#classInstVars : [
		'current'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'singleton' }
MediSkip class >> current [

	^ current ifNil: [ current := self new ]
]

{ #category : 'enumerating' }
MediSkip >> acceptableEventsDo: aBlock [

	aBlock value: MediTickEvent current
]

{ #category : 'testing' }
MediSkip >> acceptsEvent: aMediEvent [

	^ aMediEvent isTick
]

{ #category : 'processing' }
MediSkip >> afterEvent: aMediEvent do: aBlock [

	aMediEvent isTick ifTrue: [ aBlock value: MediStop current ]
]

{ #category : 'testing' }
MediSkip >> isRedex [

	^ false
]

{ #category : 'testing' }
MediSkip >> isSkip [

	^ true
]

{ #category : 'testing' }
MediSkip >> isSkipOrStop [

	^ true
]

{ #category : 'testing' }
MediSkip >> needsParenthesis [

	^ false
]

{ #category : 'printing' }
MediSkip >> printOn: aStream [

	aStream nextPutAll: 'SKIP'
]

{ #category : 'evaluating' }
MediSkip >> reduceWith: aMediNamespace [

	
]
