Class {
	#name : 'MediIdentifierPattern',
	#superclass : 'MediPattern',
	#instVars : [
		'identifier'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediIdentifierPattern class >> identifier: aSymbol [

	^ self new identifier: aSymbol asSymbol
]

{ #category : 'accessing' }
MediIdentifierPattern >> identifier [

	^ identifier
]

{ #category : 'accessing' }
MediIdentifierPattern >> identifier: aSymbol [

	identifier := aSymbol
]

{ #category : 'printing' }
MediIdentifierPattern >> printOn: aStream [

	identifier storeOn: aStream
]
