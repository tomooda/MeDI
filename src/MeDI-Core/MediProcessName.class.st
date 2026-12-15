Class {
	#name : 'MediProcessName',
	#superclass : 'MediProcess',
	#instVars : [
		'identifier',
		'arguments'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'instance creation' }
MediProcessName class >> identifier: aSymbol [

	^ self new
		  identifier: aSymbol;
		  yourself
]

{ #category : 'instance creation' }
MediProcessName class >> identifier: aSymbol arguments: anArrayOfMediExpression [

	^ self new
		  identifier: aSymbol;
		  arguments: anArrayOfMediExpression;
		  yourself
]

{ #category : 'comparing' }
MediProcessName >> = anObject [

	^ self class = anObject class and: [ identifier == anObject identifier and: [ arguments = anObject arguments ] ]
]

{ #category : 'enumerating' }
MediProcessName >> acceptableEventsDo: aBlock [

	
]

{ #category : 'testing' }
MediProcessName >> acceptsEvent: aMediEvent [

	^ false
]

{ #category : 'processing' }
MediProcessName >> afterEvent: aMediEvent do: aBlock [

	
]

{ #category : 'accessing' }
MediProcessName >> arguments [

	^ arguments
]

{ #category : 'accessing' }
MediProcessName >> arguments: anArrayOfMediExpression [

	arguments := anArrayOfMediExpression
]

{ #category : 'comparing' }
MediProcessName >> hash [

	^ self class hash bitXor: (identifier identityHash bitXor: arguments hash)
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
MediProcessName >> isRedex [

	^ true
]

{ #category : 'testing' }
MediProcessName >> needsParenthesis [

	^ false
]

{ #category : 'printing' }
MediProcessName >> printOn: aStream [

	identifier storeOn: aStream.
	arguments ifNotNil: [
			arguments ifNotEmpty: [
					aStream nextPut: $(.
					arguments do: [ :exp | exp printOn: aStream ] separatedBy: [ aStream nextPutAll: ', ' ].
					aStream nextPut: $) ] ]
]

{ #category : 'evaluating' }
MediProcessName >> reduceWith: aMediNamespace [

	^ arguments
		  ifNil: [ (aMediNamespace processAt: identifier) reduceWith: aMediNamespace ]
		  ifNotNil: [ ((aMediNamespace processAt: identifier) valueWithArguments: arguments) reduceWith: aMediNamespace ]
]

{ #category : 'DSL' }
MediProcessName >> ~ anArray [

	^ self shallowCopy arguments: anArray
]
