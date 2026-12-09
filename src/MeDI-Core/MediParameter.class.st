Class {
	#name : 'MediParameter',
	#superclass : 'MediNode',
	#instVars : [
		'identifier'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediParameter class >> identifier: aSymbol [

	^ self new
		  identifier: aSymbol asSymbol;
		  yourself
]

{ #category : 'accessing' }
MediParameter >> identifier [

	^ identifier
]

{ #category : 'accessing' }
MediParameter >> identifier: aSymbol [

	identifier := aSymbol
]

{ #category : 'controlling' }
MediParameter >> ifMediParameter: aBlock otherwise: anotherBlock [

	^ aBlock value: identifier
]

{ #category : 'testing' }
MediParameter >> isMediParameter [

	^ true
]

{ #category : 'printing' }
MediParameter >> printOn: aStream [

	aStream nextPutAll: (identifier ifNil: [ '-' ])
]
