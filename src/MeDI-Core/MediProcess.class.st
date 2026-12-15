Class {
	#name : 'MediProcess',
	#superclass : 'MediNode',
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'DSL' }
MediProcess >> // aMediProcess [

	^ self interleave: aMediProcess
]

{ #category : 'DSL' }
MediProcess >> < anArrayOfSymbol [

	^ MediParallelComposition syncChannels: anArrayOfSymbol with: self with: nil
]

{ #category : 'DSL' }
MediProcess >> >> aMediProcess [

	^ MediSequentialComposition with: self with: aMediProcess
]

{ #category : 'enumerating' }
MediProcess >> acceptableEvents [

	^ Array streamContents: [ :stream | self acceptableEventsDo: [ :event | stream nextPut: event ] ]
]

{ #category : 'enumerating' }
MediProcess >> acceptableEventsDo: aBlock [

	^ self subclassResponsibility
]

{ #category : 'testing' }
MediProcess >> acceptsEvent: aMediEvent [

	^ self subclassResponsibility
]

{ #category : 'processing' }
MediProcess >> afterEvent: aMediEvent do: aBlock [

	^ self subclassResponsibility
]

{ #category : 'DSL' }
MediProcess >> interleave: aMediProcess [

	^ MediParallelComposition interleave: self and: aMediProcess
]

{ #category : 'testing' }
MediProcess >> isRedex [

	^ self subclassResponsibility
]

{ #category : 'testing' }
MediProcess >> isSkip [

	^ false
]

{ #category : 'testing' }
MediProcess >> isSkipOrStop [

	^ false
]

{ #category : 'testing' }
MediProcess >> isStop [

	^ false
]

{ #category : 'testing' }
MediProcess >> needsParenthesis [

	^ self subclassResponsibility
]

{ #category : 'enumerating' }
MediProcess >> possibleTransitionsDo: aBlock [

	self acceptableEventsDo: [ :event | self afterEvent: event do: [ :post | aBlock value: event value: post ] ]
]

{ #category : 'processing' }
MediProcess >> reduceWith: aMediNamespace [

	^ self subclassResponsibility
]

{ #category : 'DSL' }
MediProcess >> sync: anArrayOfSymbol with: aMediProcess [

	^ MediParallelComposition syncChannels: anArrayOfSymbol with: self with: aMediProcess
]

{ #category : 'DSL' }
MediProcess >> | aMediProcess [

	^ MediExternalChoice with: self with: aMediProcess
]
