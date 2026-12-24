Class {
	#name : 'MediProcessExplorer',
	#superclass : 'Object',
	#traits : 'TMediNamespace',
	#classTraits : 'TMediNamespace classTrait',
	#instVars : [
		'agenda',
		'done'
	],
	#category : 'MeDI-Core-Process',
	#package : 'MeDI-Core',
	#tag : 'Process'
}

{ #category : 'examples' }
MediProcessExplorer class >> exampleSchedulerStateDiagram: n [

	<script: '(self exampleSchedulerStateDiagram: 4) inspect'>
	| script explorer |
	script := MediScript exampleScheduler: n.
	explorer := self new.
	script shareNamespaceWith: explorer.
	^ explorer generateMermaidStateDiagram: (explorer p: #System)
]

{ #category : 'examples' }
MediProcessExplorer class >> exampleSchedulerStateDiagramWithProcesses: n [

	<script: '(self exampleSchedulerStateDiagramWithProcesses: 2) inspect'>
	| explorer |
	explorer := (MediScript exampleScheduler: n) explorer.
	^ explorer generateMermaidStateDiagram: (explorer p: #System) displayProcess: [ :process | process printString ]
]

{ #category : 'api' }
MediProcessExplorer >> addToAgenda: aMediProcess [

	agenda add: aMediProcess.
	done add: aMediProcess
]

{ #category : 'api' }
MediProcessExplorer >> generateMermaidStateDiagram: aMediProcess [

	^ String streamContents: [ :stream | self generateMermaidStateDiagram: aMediProcess on: stream ]
]

{ #category : 'api' }
MediProcessExplorer >> generateMermaidStateDiagram: aMediProcess displayProcess: aBlock [

	^ String streamContents: [ :stream | self generateMermaidStateDiagram: aMediProcess displayProcess: aBlock on: stream ]
]

{ #category : 'api' }
MediProcessExplorer >> generateMermaidStateDiagram: aMediProcess displayProcess: aBlock on: aStream [

	| pid processNames getPid start |
	pid := 0.
	processNames := Dictionary new: 1024.
	getPid := [ :process |
		          processNames at: process ifAbsentPut: [
				          | label |
				          label := 'S' , (pid := pid + 1) printString.
				          aBlock ifNotNil: [
						          aStream
							          nextPutAll: label;
							          nextPut: $:.
						          aStream nextPutAll: (aBlock cull: process cull: label).
						          aStream cr ].
				          label ] ].
	aStream
		nextPutAll: 'stateDiagram-v2';
		cr.
	start := aMediProcess reduceWith: self.
	aStream
		nextPutAll: '[*] --> ';
		nextPutAll: (getPid value: start);
		cr.
	self startWith: (aMediProcess reduceWith: self) do: [ :pre :event :post |
			aStream
				nextPutAll: (getPid value: pre);
				nextPutAll: ' --> ';
				nextPutAll: (getPid value: post);
				nextPutAll: ' : '.
			event printOn: aStream.
			aStream cr ]
]

{ #category : 'api' }
MediProcessExplorer >> generateMermaidStateDiagram: aMediProcess on: aStream [

	self generateMermaidStateDiagram: aMediProcess displayProcess: nil on: aStream
]

{ #category : 'initialization' }
MediProcessExplorer >> initialize [

	super initialize.
	self initializeNamespace.
	agenda := OrderedCollection new.
	done := Set new
]

{ #category : 'api' }
MediProcessExplorer >> reset [

	agenda removeAll.
	done removeAll
]

{ #category : 'api' }
MediProcessExplorer >> startWith: aMediProcess do: aBlock [

	self
		reset;
		addToAgenda: (aMediProcess reduceWith: self).
	[ agenda notEmpty ] whileTrue: [
			| process |
			process := agenda removeFirst.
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

{ #category : 'api' }
MediProcessExplorer >> startWith: aMediProcess limit: aNumber do: aBlock [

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
