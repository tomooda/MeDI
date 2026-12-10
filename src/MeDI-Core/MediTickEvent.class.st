Class {
	#name : 'MediTickEvent',
	#superclass : 'MediAbstractEvent',
	#classInstVars : [
		'current'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'accessing' }
MediTickEvent class >> current [

	^ current ifNil: [ current := self new ]
]

{ #category : 'testing' }
MediTickEvent >> isTick [

	^ true
]

{ #category : 'testing' }
MediTickEvent >> matches: aMediAbstractEvent [

	^ self = aMediAbstractEvent
]

{ #category : 'printing' }
MediTickEvent >> printOn: aStream [

	aStream nextPut: $✓
]
