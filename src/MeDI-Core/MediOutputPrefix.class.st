Class {
	#name : 'MediOutputPrefix',
	#superclass : 'MediAbstractPrefix',
	#instVars : [
		'process'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'instance creation' }
MediOutputPrefix class >> event: aMediEvent process: aMediProcess [

	^ self new
		  event: aMediEvent;
		  process: aMediProcess;
		  yourself
]

{ #category : 'associating' }
MediOutputPrefix >> -> aMediProcess [

	^ event -> (process -> aMediProcess)
]

{ #category : 'comparing' }
MediOutputPrefix >> = anObject [

	^ super = anObject and: [ process = anObject process ]
]

{ #category : 'processing' }
MediOutputPrefix >> afterEvent: aMediEvent do: aBlock [

	(aMediEvent matches: event) ifTrue: [ aBlock value: process ]
]

{ #category : 'comparing' }
MediOutputPrefix >> hash [

	^ super hash bitXor: process hash
]

{ #category : 'printing' }
MediOutputPrefix >> printOn: aStream [

	event printOn: aStream.
	aStream nextPutAll: ' -> '.
	process needsParenthesis ifTrue: [ aStream nextPut: $( ].
	process printOn: aStream.
	process needsParenthesis ifTrue: [ aStream nextPut: $) ]
]

{ #category : 'accessing' }
MediOutputPrefix >> process [

	^ process
]

{ #category : 'accessing' }
MediOutputPrefix >> process: anObject [

	process := anObject
]
