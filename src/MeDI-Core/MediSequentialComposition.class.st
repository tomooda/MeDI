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

	processes first acceptableEventsDo: [ :event |
			aBlock value: (event isTick
					 ifTrue: [ MediTauEvent current ]
					 ifFalse: [ event ]) ]
]

{ #category : 'testing' }
MediSequentialComposition >> acceptsEvent: aMediEvent [

	^ (processes first acceptsEvent: aMediEvent) or: [ aMediEvent isTau and: [ processes first acceptsEvent: MediTickEvent current ] ]
]

{ #category : 'processing' }
MediSequentialComposition >> afterEvent: aMediEvent do: aBlock [

	| process |
	process := processes first.
	process isSkip
		ifTrue: [
				aMediEvent isTau ifTrue: [
						processes size = 2
							ifTrue: [ aBlock value: processes second ]
							ifFalse: [ aBlock value: (self shallowCopy processes: processes allButFirst) ] ] ]
		ifFalse: [
				process afterEvent: aMediEvent do: [ :post |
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
			  p isRedex or: [ p isStop ] ]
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
	p isRedex ifTrue: [ p := p reduceWith: aMediNamespace ].
	p isStop ifTrue: [ ^ aMediNamespace stop ].
	p == processes first ifFalse: [
			^ self shallowCopy processes: (processes copy
					   at: 1 put: p;
					   yourself) ]
]
