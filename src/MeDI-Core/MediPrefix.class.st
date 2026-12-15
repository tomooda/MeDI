Class {
	#name : 'MediPrefix',
	#superclass : 'MediAbstractPrefix',
	#instVars : [
		'process'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'instance creation' }
MediPrefix class >> event: aMediEvent process: aMediProcess [

	^ self new
		  event: aMediEvent;
		  process: aMediProcess;
		  yourself
]

{ #category : 'associating' }
MediPrefix >> -> aMediProcess [

	^ event -> (process -> aMediProcess)
]

{ #category : 'comparing' }
MediPrefix >> = anObject [

	^ super = anObject and: [ process = anObject process ]
]

{ #category : 'processing' }
MediPrefix >> afterEvent: aMediEvent do: aBlock [

	event = aMediEvent ifTrue: [ aBlock value: process ]
]

{ #category : 'comparing' }
MediPrefix >> hash [

	^ super hash bitXor: process hash
]

{ #category : 'printing' }
MediPrefix >> printOn: aStream [

	event printOn: aStream.
	aStream nextPutAll: ' -> '.
	process needsParenthesis ifTrue: [ aStream nextPut: $( ].
	process printOn: aStream.
	process needsParenthesis ifTrue: [ aStream nextPut: $) ]
]

{ #category : 'accessing' }
MediPrefix >> process [

	^ process
]

{ #category : 'accessing' }
MediPrefix >> process: aMediProcess [

	process := aMediProcess
]
