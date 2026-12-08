Class {
	#name : 'MediNode',
	#superclass : 'Object',
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'converting' }
MediNode >> asMediExpression [

	^ self
]

{ #category : 'converting' }
MediNode >> asMediPattern [

	^ self
]

{ #category : 'testing' }
MediNode >> isMediPattern [

	^ false
]

{ #category : 'testing' }
MediNode >> isMediProcess [

	^ false
]
