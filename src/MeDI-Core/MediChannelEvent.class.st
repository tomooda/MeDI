Class {
	#name : 'MediChannelEvent',
	#superclass : 'MediAbstractEvent',
	#instVars : [
		'fields',
		'channel'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'DSL' }
MediChannelEvent >> -> aMediProcess [

	^ self subclassResponsibility
]

{ #category : 'comparing' }
MediChannelEvent >> = anObject [

	^ self class = anObject class and: [ channel == anObject channel and: [ fields = anObject fields ] ]
]

{ #category : 'accessing' }
MediChannelEvent >> channel [

	^ channel
]

{ #category : 'accessing' }
MediChannelEvent >> channel: aSymbol [

	channel := aSymbol
]

{ #category : 'accessing' }
MediChannelEvent >> fields [

	^ fields
]

{ #category : 'accessing' }
MediChannelEvent >> fields: anArrayOfMediField [

	fields := anArrayOfMediField
]

{ #category : 'comparing' }
MediChannelEvent >> hash [

	^ self class hash bitXor: (channel identityHash bitXor: fields hash)
]

{ #category : 'testing' }
MediChannelEvent >> isChannel [

	^ true
]

{ #category : 'printing' }
MediChannelEvent >> printOn: aStream [

	aStream nextPutAll: (channel ifNil: [ '-' ]).
	fields ifNotNil: [
			fields do: [ :field |
					aStream nextPut: $..
					field printOn: aStream ] ]
]
