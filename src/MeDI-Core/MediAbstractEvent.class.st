Class {
	#name : 'MediAbstractEvent',
	#superclass : 'MediNode',
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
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
