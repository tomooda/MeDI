Class {
	#name : 'MediAbstractPrefix',
	#superclass : 'MediProcess',
	#instVars : [
		'event'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'comparing' }
MediAbstractPrefix >> = anObject [

	^ self class = anObject class and: [ event = anObject event  ]
]

{ #category : 'enumerating' }
MediAbstractPrefix >> acceptableEventsDo: aBlock [

	aBlock value: event
]

{ #category : 'testing' }
MediAbstractPrefix >> acceptsEvent: aMediEvent [

	^ event matches: aMediEvent
]

{ #category : 'accessing' }
MediAbstractPrefix >> event [

	^ event
]

{ #category : 'accessing' }
MediAbstractPrefix >> event: aMediEvent [

	event := aMediEvent
]

{ #category : 'comparing' }
MediAbstractPrefix >> hash [

	^ self class hash bitXor: event hash
]

{ #category : 'testing' }
MediAbstractPrefix >> isRedex [

	^ false
]

{ #category : 'testing' }
MediAbstractPrefix >> needsParenthesis [

	^ true
]

{ #category : 'evaluating' }
MediAbstractPrefix >> reduceWith: aMediNamespace [
	"I'm ready to enumerate events"

	
]
