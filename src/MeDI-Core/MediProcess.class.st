Class {
	#name : 'MediProcess',
	#superclass : 'MediNode',
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'converting' }
MediProcess >> asMediProcess [

	^ self
]

{ #category : 'testing' }
MediProcess >> isMediExternalChoice [

	^ false
]

{ #category : 'testing' }
MediProcess >> isMediProcess [

	^ true
]

{ #category : 'testing' }
MediProcess >> needsParenthesis [

	^ self subclassResponsibility
]

{ #category : 'DSL' }
MediProcess >> | aMediProcess [

	^ MediExternalChoice with: self with: aMediProcess
]
