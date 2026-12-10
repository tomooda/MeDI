Class {
	#name : 'MediOutputEvent',
	#superclass : 'MediAbstractEvent',
	#instVars : [
		'output'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediOutputEvent class >> channel: aSymbol fields: anArray output: aBlock [

	^ self new
		  channel: aSymbol;
		  fields: anArray;
		  output: aBlock;
		  yourself
]

{ #category : 'DSL' }
MediOutputEvent >> -> aMediProcess [

	^ MediOutputPrefix event: self process: aMediProcess
]

{ #category : 'comparing' }
MediOutputEvent >> = anObject [

	^ super = anObject and: [ output = anObject output ]
]

{ #category : 'comparing' }
MediOutputEvent >> hash [

	^ super hash bitXor: output hash
]

{ #category : 'testing' }
MediOutputEvent >> matches: aMediAbstractEvent [

	^ aMediAbstractEvent class = MediInputEvent and: [
		  channel == aMediAbstractEvent channel and: [ fields = aMediAbstractEvent fields ] ]
]

{ #category : 'accessing' }
MediOutputEvent >> output [

	^ output
]

{ #category : 'accessing' }
MediOutputEvent >> output: aBlock [

	output := aBlock
]

{ #category : 'printing' }
MediOutputEvent >> printOn: aStream [

	super printOn: aStream.
	aStream nextPutAll: '!{'.
	output ifNotNil: [ output do: [ :value | value printOn: aStream ] separatedBy: [ aStream nextPutAll: ' . ' ] ].
	aStream nextPut: $}
]
