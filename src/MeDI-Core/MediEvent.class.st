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

	^ self appendCommunicationField: anObject asMediExpression
]

{ #category : 'DSL' }
MediEvent >> ? aSymbol [

	^ self appendCommunicationField: aSymbol asMediPattern
]

{ #category : 'appending' }
MediEvent >> appendCommunicationField: aMediField [

	^ self copy
		  communicationFields:
			  (communicationFields ifNil: [ Array with: aMediField ] ifNotNil: [ communicationFields copyWith: aMediField ]);
		  yourself
]

{ #category : 'appending' }
MediEvent >> appendField: aMediField [

	^ self copy
		  fields: (fields ifNil: [ Array with: aMediField ] ifNotNil: [ fields copyWith: aMediField ]);
		  yourself
]

{ #category : 'appending' }
MediEvent >> appendFieldParameter: aSymbol [

	| pattern |
	pattern := MediIdentifierPattern identifier: aSymbol.
	^ self copy
		  fields: (fields ifNil: [ Array with: pattern ] ifNotNil: [ fields copyWith: pattern ]);
		  yourself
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

{ #category : 'testing' }
MediEvent >> hasFields [

	^ fields notNil or: [ communicationFields notNil ]
]

{ #category : 'printing' }
MediEvent >> printOn: aStream [

	channel storeOn: aStream.
	fields ifNotNil: [
			fields do: [ :field |
					aStream nextPut: $~.
					field printOn: aStream ] ].
	communicationFields ifNotNil: [
			communicationFields do: [ :field |
					aStream nextPut: (field isMediPattern
							 ifTrue: [ $? ]
							 ifFalse: [ $! ]).
					field printOn: aStream ] ]
]

{ #category : 'DSL' }
MediEvent >> ~ anArray [

	^ self copy fields: (anArray collect: #asMediExpression)
]

{ #category : 'DSL' }
MediEvent >> ~> aMediProcess [

	^ MediPrefix event: self process: aMediProcess asMediProcess
]
