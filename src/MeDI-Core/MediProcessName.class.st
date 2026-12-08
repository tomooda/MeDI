Class {
	#name : 'MediProcessName',
	#superclass : 'MediProcess',
	#instVars : [
		'identifier'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediProcessName class >> identifier: aSymbol [

	^ self new
		  identifier: aSymbol;
		  yourself
]

{ #category : 'accessing' }
MediProcessName >> identifier [

	^ identifier
]

{ #category : 'accessing' }
MediProcessName >> identifier: aSymbol [

	identifier := aSymbol
]

{ #category : 'testing' }
MediProcessName >> needsParenthesis [

	^ false
]

{ #category : 'printing' }
MediProcessName >> printOn: aStream [

	identifier storeOn: aStream
]
