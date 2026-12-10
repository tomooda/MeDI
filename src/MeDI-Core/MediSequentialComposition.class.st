Class {
	#name : 'MediSequentialComposition',
	#superclass : 'MediProcess',
	#instVars : [
		'processes'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
}

{ #category : 'instance creation' }
MediSequentialComposition class >> with: aMediProcess with: anotherMediProcess [

	^ self new processes: (Array streamContents: [ :stream |
				   aMediProcess class = self
					   ifTrue: [ stream nextPutAll: aMediProcess processes ]
					   ifFalse: [ stream nextPut: aMediProcess ].
				   anotherMediProcess class = self
					   ifTrue: [ stream nextPutAll: anotherMediProcess processes ]
					   ifFalse: [ stream nextPut: anotherMediProcess ] ])
]

{ #category : 'comparing' }
MediSequentialComposition >> = anObject [

	^ self class = anObject class and: [ processes = anObject processes ]
]

{ #category : 'enumerating' }
MediSequentialComposition >> acceptableEventsDo: aBlock [

	processes first acceptableEventsDo: aBlock
]

{ #category : 'testing' }
MediSequentialComposition >> acceptsEvent: aMediEvent [

	^ processes first acceptsEvent: aMediEvent
]

{ #category : 'processing' }
MediSequentialComposition >> afterEvent: aMediEvent do: aBlock [

	| process |
	process := processes first.
	process afterEvent: aMediEvent do: [ :post |
			post isSkip
				ifTrue: [ aBlock value: (self shallowCopy processes: processes allButFirst) ]
				ifFalse: [
						aBlock value: (self shallowCopy processes: (processes copy
									  at: 1 put: post;
									  yourself)) ] ]
]

{ #category : 'comparing' }
MediSequentialComposition >> hash [

	^ self class hash bitXor: processes hash
]

{ #category : 'testing' }
MediSequentialComposition >> isRedex [

	^ processes size <= 1 or: [
			  | p |
			  p := processes first.
			  p isRedex or: [ p isStop or: [ p isSkip ] ] ]
]

{ #category : 'testing' }
MediSequentialComposition >> needsParenthesis [

	^ true
]

{ #category : 'printing' }
MediSequentialComposition >> printOn: aStream [

	processes
		do: [ :process |
				process needsParenthesis ifTrue: [ aStream nextPut: $( ].
				process printOn: aStream.
				process needsParenthesis ifTrue: [ aStream nextPut: $) ] ]
		separatedBy: [ aStream nextPutAll: ' ; ' ]
]

{ #category : 'accessing' }
MediSequentialComposition >> processes [

	^ processes
]

{ #category : 'accessing' }
MediSequentialComposition >> processes: anArrayOfMediProcess [

	processes := anArrayOfMediProcess
]

{ #category : 'evaluating' }
MediSequentialComposition >> reduceWith: aMediNamespace [

	| p |
	processes size = 0 ifTrue: [ ^ aMediNamespace stop ].
	processes size = 1 ifTrue: [ ^ processes first reduceWith: aMediNamespace ].
	p := processes first.
	p isStop ifTrue: [ ^ p ].
	p isSkip ifTrue: [ ^ (self shallowCopy processes: processes copyWithoutFirst) reduceWith: aMediNamespace ]
]
