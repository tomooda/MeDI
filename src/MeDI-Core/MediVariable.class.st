Class {
	#name : 'MediVariable',
	#superclass : 'MediExpression',
	#instVars : [
		'identifier'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediVariable class >> identifier: aSymbol [

	^ self new
		  identifier: aSymbol;
		  yourself
]

{ #category : 'accessing' }
MediVariable >> identifier [

	^ identifier
]

{ #category : 'accessing' }
MediVariable >> identifier: aSymbol [

	identifier := aSymbol
]

{ #category : 'printing' }
MediVariable >> printOn: aStream [

	identifier storeOn: aStream
]
