Class {
	#name : 'MediTickEvent',
	#superclass : 'MediAbstractEvent',
	#classInstVars : [
		'current'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'singleton' }
MediTickEvent class >> current [

	^ current ifNil: [ current := self new ]
]

{ #category : 'associating' }
MediTickEvent >> -> aMediProcess [

	^ self error: 'tick event should not be used as a prefix'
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
