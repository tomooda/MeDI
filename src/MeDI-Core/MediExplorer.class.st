Class {
	#name : 'MediExplorer',
	#superclass : 'Object',
	#traits : 'TMediNamespace',
	#classTraits : 'TMediNamespace classTrait',
	#instVars : [
		'agenda',
		'done'
	],
	#category : 'MeDI-Core-Engine',
	#package : 'MeDI-Core',
	#tag : 'Engine'
}

{ #category : 'examples' }
MediExplorer class >> exampleSchedulerStateDiagram: n [

	<script: '(self exampleSchedulerStateDiagram: 2) inspect'>
	| script explorer |
	script := MediScript exampleScheduler: n.
	explorer := MediExplorer new.
	script shareNamespaceWith: explorer.
	^ explorer generateMermaidStateDiagram: (explorer p: #System)
]

{ #category : 'api' }
MediExplorer >> addToAgenda: aMediProcess [

	agenda add: aMediProcess.
	done add: aMediProcess
]

{ #category : 'api' }
MediExplorer >> generateMermaidStateDiagram: aMediProcess [

	^ String streamContents: [ :stream | self generateMermaidStateDiagram: aMediProcess on: stream ]
]

{ #category : 'api' }
MediExplorer >> generateMermaidStateDiagram: aMediProcess on: aStream [

	| pid processNames getPid |
	pid := 0.
	processNames := Dictionary new: 1024.
	getPid := [ :process |
		          processNames at: process ifAbsentPut: [
				          | label |
				          label := 'S' , (pid := pid + 1) printString.
				          aStream
					          nextPutAll: label;
					          nextPut: $:.
				          process printOn: aStream.
				          aStream cr.
				          label ] ].
	aStream
		nextPutAll: 'stateDiagram-v2';
		cr.
	self startWith: (aMediProcess reduceWith: self) limit: 100 do: [ :pre :event :post |
			| prePid postPid |
			prePid := getPid value: pre.
			postPid := getPid value: post.
			aStream
				nextPutAll: prePid;
				nextPutAll: ' --> ';
				nextPutAll: postPid;
				nextPutAll: ' : '.
			event printOn: aStream.
			aStream cr ]
]

{ #category : 'initialization' }
MediExplorer >> initialize [

	super initialize.
	self initializeNamespace.
	agenda := OrderedCollection new.
	done := Set new
]

{ #category : 'api' }
MediExplorer >> reset [

	agenda removeAll.
	done removeAll
]

{ #category : 'api' }
MediExplorer >> startWith: aMediProcess limit: aNumber do: aBlock [

	| count |
	self
		reset;
		addToAgenda: (aMediProcess reduceWith: self).
	count := 0.
	[ agenda notEmpty ] whileTrue: [
			| process |
			process := agenda removeFirst.
			(count := count + 1) < aNumber ifFalse: [ ^ self ].
			process acceptableEventsDo: [ :event |
					process afterEvent: event do: [ :redex |
							| post |
							post := redex reduceWith: self.
							(event isTick and: [ post isStop not ])
								ifTrue: [ aBlock value: process value: self tau value: post ]
								ifFalse: [ aBlock value: process value: event value: post ].
							(done includes: post) ifFalse: [
									done add: post.
									agenda addLast: post ] ] ] ]
]
