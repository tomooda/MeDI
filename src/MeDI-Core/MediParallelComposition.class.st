Class {
	#name : 'MediParallelComposition',
	#superclass : 'MediProcess',
	#instVars : [
		'channels',
		'process1',
		'process2'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'instance creation' }
MediParallelComposition class >> interleave: aMediProcess and: anotherMediProcess [

	^ self new
		  process1: aMediProcess;
		  process2: anotherMediProcess;
		  yourself
]

{ #category : 'instance creation' }
MediParallelComposition class >> syncChannels: aSetOfSymbol with: aMediProcess with: anotherMediProcess [

	^ self new
		  channels: aSetOfSymbol asSet;
		  process1: aMediProcess;
		  process2: anotherMediProcess;
		  yourself
]

{ #category : 'comparing' }
MediParallelComposition >> = anObject [

	^ self class = anObject class and: [
		  channels = anObject channels and: [ process1 = anObject process1 and: [ process2 = anObject process2 ] ] ]
]

{ #category : 'DSL' }
MediParallelComposition >> > aMediProcess [

	process2 ifNotNil: [ ^ self doesNotUnderstand: (Message selector: #> arguments: { aMediProcess }) ].
	process2 := aMediProcess
]

{ #category : 'enumerating' }
MediParallelComposition >> acceptableEventsDo: aBlock [

	(channels isNil or: [ channels isEmpty ])
		ifTrue: [
				| hasTick |
				hasTick := false.
				process1 acceptableEventsDo: [ :event |
						event isTick
							ifTrue: [ hasTick := true ]
							ifFalse: [ aBlock value: event ] ].
				process2 acceptableEventsDo: [ :event | (event isTick not or: [ hasTick ]) ifTrue: [ aBlock value: event ] ] ]
		ifFalse: [
				process1 acceptableEventsDo: [ :event |
						((event isChannel and: [ channels includes: event channel ]) or: [ event isTick ])
							ifTrue: [ (process2 acceptsEvent: event) ifTrue: [ aBlock value: event ] ]
							ifFalse: [ aBlock value: event ] ].

				process2 acceptableEventsDo: [ :event |
					((event isChannel and: [ channels includes: event channel ]) or: [ event isTick ]) ifFalse: [ aBlock value: event ] ] ]
]

{ #category : 'testing' }
MediParallelComposition >> acceptsEvent: aMediEvent [

	^ ((channels notNil and: [ channels includes: aMediEvent channel ]) or: [ aMediEvent isTick ])
		  ifTrue: [ (process1 acceptsEvent: aMediEvent) and: [ process2 acceptsEvent: aMediEvent ] ]
		  ifFalse: [ (process1 acceptsEvent: aMediEvent) or: [ process2 acceptsEvent: aMediEvent ] ]
]

{ #category : 'processing' }
MediParallelComposition >> afterEvent: aMediEvent do: aBlock [

	(aMediEvent isTick or: [ aMediEvent isChannel and: [ channels notNil and: [ channels includes: aMediEvent channel ] ] ])
		ifTrue: [
				process1 afterEvent: aMediEvent do: [ :post1 |
						process2 afterEvent: aMediEvent do: [ :post2 |
								aBlock value: (self shallowCopy
										 process1: post1;
										 process2: post2) ] ] ]
		ifFalse: [
				process1 afterEvent: aMediEvent do: [ :post | aBlock value: (self shallowCopy process1: post) ].
				process2 afterEvent: aMediEvent do: [ :post | aBlock value: (self shallowCopy process2: post) ] ]
]

{ #category : 'accessing' }
MediParallelComposition >> channels [

	^ channels
]

{ #category : 'accessing' }
MediParallelComposition >> channels: aSetOfSymbol [

	channels := aSetOfSymbol
]

{ #category : 'comparing' }
MediParallelComposition >> hash [

	^ self class hash bitXor: (channels hash bitXor: (process1 hash bitXor: process2 hash))
]

{ #category : 'testing' }
MediParallelComposition >> isRedex [

	^ process1 isRedex or: [
			  process2 isRedex or: [
					  (channels isNil or: [ channels isEmpty ])
						  ifTrue: [ process1 isSkipOrStop or: [ process2 isSkipOrStop ] ]
						  ifFalse: [ process1 isSkipOrStop and: [ process2 isSkipOrStop ] ] ] ]
]

{ #category : 'testing' }
MediParallelComposition >> needsParenthesis [

	^ true
]

{ #category : 'printing' }
MediParallelComposition >> printOn: aStream [

	process1 printOn: aStream.
	channels ifNil: [ aStream nextPutAll: ' // ' ] ifNotNil: [
			aStream nextPutAll: '<{'.
			channels do: [ :symbol | aStream nextPutAll: symbol ] separatedBy: [ aStream nextPutAll: ' . ' ].
			aStream nextPutAll: '}>' ].
	process2 needsParenthesis ifTrue: [ aStream nextPut: $( ].
	process2 printOn: aStream.
	process2 needsParenthesis ifTrue: [ aStream nextPut: $) ]
]

{ #category : 'accessing' }
MediParallelComposition >> process1 [

	^ process1
]

{ #category : 'accessing' }
MediParallelComposition >> process1: anObject [

	process1 := anObject
]

{ #category : 'accessing' }
MediParallelComposition >> process2 [

	^ process2
]

{ #category : 'accessing' }
MediParallelComposition >> process2: anObject [

	process2 := anObject
]

{ #category : 'evaluating' }
MediParallelComposition >> reduceWith: aMediNamespace [

	| reduced1 reduced2 |
	(channels isNil or: [ channels isEmpty ])
		ifTrue: [
				process1 isSkipOrStop ifTrue: [ ^ process2 reduceWith: aMediNamespace ].
				process2 isSkipOrStop ifTrue: [ ^ process1 reduceWith: aMediNamespace ] ]
		ifFalse: [
				(process1 isSkipOrStop and: [ process2 isSkipOrStop ]) ifTrue: [
						process1 isSkip ifTrue: [ ^ process2 reduceWith: aMediNamespace ].
						process2 isSkip ifTrue: [ ^ process1 reduceWith: aMediNamespace ].
						^ aMediNamespace stop ] ].
	reduced1 := process1 reduceWith: aMediNamespace.
	reduced2 := process2 reduceWith: aMediNamespace.
	(reduced1 == process1 and: [ reduced2 == process2 ]) ifFalse: [
			^ self shallowCopy
				  process1: reduced1;
				  process2: reduced2 ]
]
