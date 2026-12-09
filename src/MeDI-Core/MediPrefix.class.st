Class {
	#name : 'MediPrefix',
	#superclass : 'MediProcess',
	#instVars : [
		'event',
		'process'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediPrefix class >> event: aMediEvent [

	^ self new
		  event: aMediEvent;
		  yourself
]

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

	^ self class = anObject class and: [ event = anObject event and: [ process = anObject process ] ]
]

{ #category : 'enumerating' }
MediPrefix >> acceptableEventsDo: aBlock [

	aBlock value: event
]

{ #category : 'testing' }
MediPrefix >> acceptsEvent: aMediEvent [

	^ (event matches: aMediEvent) notNil
]

{ #category : 'accessing' }
MediPrefix >> event [

	^ event
]

{ #category : 'accessing' }
MediPrefix >> event: aMediEvent [

	event := aMediEvent
]

{ #category : 'comparing' }
MediPrefix >> hash [

	^ self class hash bitXor: (event hash bitXor: process hash)
]

{ #category : 'testing' }
MediPrefix >> needsParenthesis [

	^ true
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
