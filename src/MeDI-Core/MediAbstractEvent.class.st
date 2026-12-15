Class {
	#name : 'MediAbstractEvent',
	#superclass : 'MediNode',
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'testing' }
MediAbstractEvent >> isChannel [

	^ false
]

{ #category : 'testing' }
MediAbstractEvent >> isTau [

	^ false
]

{ #category : 'testing' }
MediAbstractEvent >> isTick [

	^ false
]

{ #category : 'testing' }
MediAbstractEvent >> matches: aMediAbstractEvent [

	^ self subclassResponsibility
]
