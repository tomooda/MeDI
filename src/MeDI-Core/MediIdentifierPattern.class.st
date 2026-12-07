Class {
	#name : 'MediIdentifierPattern',
	#superclass : 'MediPattern',
	#instVars : [
		'identifier'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediIdentifierPattern >> identifier [

	^ identifier
]

{ #category : 'accessing' }
MediIdentifierPattern >> identifier: aSymbol [

	identifier := aSymbol
]
