Class {
	#name : 'MediInputPrefix',
	#superclass : 'MediAbstractPrefix',
	#instVars : [
		'block'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'instance creation' }
MediInputPrefix class >> event: aMediEvent block: aBlock [

	^ self new
		  event: aMediEvent;
		  block: aBlock;
		  yourself
]

{ #category : 'processing' }
MediInputPrefix >> afterEvent: aMediEvent do: aBlock [

	(aMediEvent matches: event) ifTrue: [ aBlock value: (block valueWithArguments: aMediEvent output) ]
]

{ #category : 'accessing' }
MediInputPrefix >> block [

	^ block
]

{ #category : 'accessing' }
MediInputPrefix >> block: aBlock [

	block := aBlock
]

{ #category : 'printing' }
MediInputPrefix >> printOn: aStream [

	event ifNotNil: [ event printOn: aStream ] ifNil: [ aStream nextPut: $- ].
	aStream nextPutAll: (block ifNotNil: [ block sourceNode sourceCode ] ifNil: [ '-' ])
]
