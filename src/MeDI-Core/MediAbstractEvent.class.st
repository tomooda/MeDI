Class {
	#name : 'MediAbstractEvent',
	#superclass : 'MediNode',
	#instVars : [
		'fields',
		'channel'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'DSL' }
MediAbstractEvent >> -> aMediProcess [

	^ self subclassResponsibility
]

{ #category : 'comparing' }
MediAbstractEvent >> = anObject [

	^ self class = anObject class and: [ channel == anObject channel and: [ fields = anObject fields ] ]
]

{ #category : 'accessing' }
MediAbstractEvent >> channel [

	^ channel
]

{ #category : 'accessing' }
MediAbstractEvent >> channel: aSymbol [

	channel := aSymbol
]

{ #category : 'accessing' }
MediAbstractEvent >> fields [

	^ fields
]

{ #category : 'accessing' }
MediAbstractEvent >> fields: anArrayOfMediField [

	fields := anArrayOfMediField
]

{ #category : 'comparing' }
MediAbstractEvent >> hash [

	^ self class hash bitXor: (channel identityHash bitXor: fields hash)
]

{ #category : 'testing' }
MediAbstractEvent >> matches: aMediAbstractEvent [

	^ self subclassResponsibility
]

{ #category : 'printing' }
MediAbstractEvent >> printOn: aStream [

	aStream nextPutAll: (channel ifNil: [ '-' ]).
	fields ifNotNil: [
			fields do: [ :field |
					aStream nextPut: $..
					field printOn: aStream ] ]
]
