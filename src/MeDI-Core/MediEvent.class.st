Class {
	#name : 'MediEvent',
	#superclass : 'MediNode',
	#instVars : [
		'channel',
		'fields',
		'communicationFields'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediEvent class >> channel: aSymbol [

	^ self new
		  channel: aSymbol asSymbol;
		  yourself
]

{ #category : 'DSL' }
MediEvent >> ! anObject [

	^ self shallowCopy communicationFields:
		  (communicationFields ifNil: [ Array with: anObject ] ifNotNil: [ communicationFields copyWith: anObject ])
]

{ #category : 'DSL' }
MediEvent >> -> aMediProcess [

	^ MediPrefix event: self process: aMediProcess
]

{ #category : 'comparing' }
MediEvent >> = anObject [

	^ self class = anObject class and: [
		  channel == anObject channel and: [ fields = anObject fields and: [ communicationFields = anObject communicationFields ] ] ]
]

{ #category : 'DSL' }
MediEvent >> ? aSymbol [

	^ self shallowCopy communicationFields: (communicationFields
	ifNil: [ Array with: (MediParameter identifier: aSymbol) ]
	ifNotNil: [ communicationFields copyWith: (MediParameter identifier: aSymbol) ])
]

{ #category : 'accessing' }
MediEvent >> channel [

	^ channel
]

{ #category : 'accessing' }
MediEvent >> channel: aSymbol [

	channel := aSymbol
]

{ #category : 'accessing' }
MediEvent >> communicationFields [

	^ communicationFields
]

{ #category : 'accessing' }
MediEvent >> communicationFields: anArrayOfMediField [

	communicationFields := anArrayOfMediField
]

{ #category : 'accessing' }
MediEvent >> fields [

	^ fields
]

{ #category : 'accessing' }
MediEvent >> fields: anArrayOfMediField [

	fields := anArrayOfMediField
]

{ #category : 'comparing' }
MediEvent >> hash [

	^ self class hash bitXor: (channel identityHash bitXor: (fields hash bitXor: communicationFields hash))
]

{ #category : 'pattern matching' }
MediEvent >> matches: aMediEvent [

	| communicationFields2 size matches |
	channel == aMediEvent channel ifFalse: [ ^ nil ].
	fields = aMediEvent fields ifFalse: [ ^ nil ].
	communicationFields2 := aMediEvent communicationFields.
	communicationFields ifNil: [
			communicationFields2 ifNil: [ ^ true ].
			^ nil ].
	communicationFields2 ifNil: [ ^ nil ].
	size := communicationFields size.
	communicationFields2 size = size ifFalse: [ ^ nil ].
	matches := Array new: size.
	1 to: size do: [ :index |
			(communicationFields at: index)
				ifMediParameter: [ :symbol1 |
						(communicationFields2 at: index)
							ifMediParameter: [ :symbol2 | ^ nil ]
							otherwise: [ :obj2 | matches at: index put: symbol1 -> obj2 ] ]
				otherwise: [ :obj1 |
						(communicationFields2 at: index)
							ifMediParameter: [ :symbol2 | matches at: index put: symbol2 -> obj1 ]
							otherwise: [ :obj2 | ^ nil ] ] ].
	^ matches
]

{ #category : 'accessing' }
MediEvent >> numFields [

	^ (fields ifNil: [ 0 ] ifNotNil: #size) + (communicationFields ifNil: [ 0 ] ifNotNil: #size)
]

{ #category : 'printing' }
MediEvent >> printOn: aStream [

	aStream nextPutAll: (channel ifNil: [ '-' ]).
	fields ifNotNil: [
			fields do: [ :field |
					aStream nextPut: $..
					field printOn: aStream ] ].
	communicationFields ifNotNil: [
			communicationFields do: [ :field |
					aStream nextPut: (field isMediParameter
							 ifTrue: [ $? ]
							 ifFalse: [ $! ]).
					field printOn: aStream ] ]
]

{ #category : 'DSL' }
MediEvent >> ~ anArray [

	^ self shallowCopy fields: anArray
]
