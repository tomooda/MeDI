Class {
	#name : 'MediTauEvent',
	#superclass : 'MediAbstractEvent',
	#classInstVars : [
		'current'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'singleton' }
MediTauEvent class >> current [

	^ current ifNil: [ current := self new ]
]

{ #category : 'associating' }
MediTauEvent >> -> aMediProcess [

	^ MediPrefix event: self process: aMediProcess
]

{ #category : 'testing' }
MediTauEvent >> isTau [

	^ true
]

{ #category : 'testing' }
MediTauEvent >> matches: aMediAbstractEvent [

	^ self = aMediAbstractEvent
]

{ #category : 'printing' }
MediTauEvent >> printOn: aStream [

	aStream nextPut: $τ
]
