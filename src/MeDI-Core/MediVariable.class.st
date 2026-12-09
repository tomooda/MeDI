Class {
	#name : 'MediVariable',
	#superclass : 'MediNode',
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

{ #category : 'comparing' }
MediVariable >> = anObject [

	^ self class = anObject class and: [ identifier == anObject identifier ]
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
