Class {
	#name : 'MediParallelComposition',
	#superclass : 'MediProcess',
	#instVars : [
		'channels',
		'process1',
		'process2'
	],
	#category : 'MeDI-Core-AST',
	#package : 'MeDI-Core',
	#tag : 'AST'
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
				process1 acceptableEventsDo: aBlock.
				process2 acceptableEventsDo: aBlock ]
		ifFalse: [
				process1 acceptableEventsDo: [ :event |
						(channels includes: event channel)
							ifTrue: [ (process2 acceptsEvent: event) ifTrue: [ aBlock value: event ] ]
							ifFalse: [ aBlock value: event ] ].

				process2 acceptableEventsDo: [ :event | (channels includes: event channel) ifFalse: [ aBlock value: event ] ] ]
]

{ #category : 'testing' }
MediParallelComposition >> acceptsEvent: aMediEvent [

	^ (channels notNil and: [ channels includes: aMediEvent channel ])
		  ifTrue: [ (process1 acceptsEvent: aMediEvent) and: [ process2 acceptsEvent: aMediEvent ] ]
		  ifFalse: [ (process1 acceptsEvent: aMediEvent) or: [ process2 acceptsEvent: aMediEvent ] ]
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
MediParallelComposition >> needsParenthesis [

	^ true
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

	(channels isNil or: [ channels isEmpty ]) ifTrue: [
			process1 isSkipOrStop ifTrue: [ ^ process2 reduceWith: aMediNamespace ].
			process2 isSkipOrStop ifTrue: [ ^ process1 reduceWith: aMediNamespace ] ]
]
