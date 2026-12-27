Class {
	#name : 'MediLabelledTransitionSystem',
	#superclass : 'Object',
	#instVars : [
		'nodes',
		'transitions',
		'processes',
		'startNodes'
	],
	#category : 'MeDI-Core-Labelled Transition System',
	#package : 'MeDI-Core',
	#tag : 'Labelled Transition System'
}

{ #category : 'examples' }
MediLabelledTransitionSystem class >> exampleSchedulerStateDiagram: n [

	<script: '(self exampleSchedulerStateDiagram: 2) inspect'>
	^ (MediScript exampleScheduler: n) ltsAt: #System
]

{ #category : 'instance creation' }
MediLabelledTransitionSystem class >> from: aMediProcess namespace: aMediNamespace [

	^ MediLTSBuilder new
		  namespace: aMediNamespace;
		  process: aMediProcess;
		  build
]

{ #category : 'adding' }
MediLabelledTransitionSystem >> addNode: aMediLTSNode [

	nodes add: aMediLTSNode
]

{ #category : 'adding' }
MediLabelledTransitionSystem >> addNode: aMediLTSNode process: aMediProcess [

	nodes add: aMediLTSNode.
	processes at: aMediLTSNode put: aMediProcess
]

{ #category : 'adding' }
MediLabelledTransitionSystem >> addStartNode: aMediLTSNode [

	^ startNodes add: aMediLTSNode
]

{ #category : 'adding' }
MediLabelledTransitionSystem >> addTransitionFrom: aMediLTSNode event: aMediEvent to: anotherMediLTSNode [

	| destinations |
	destinations := (transitions at: aMediLTSNode ifAbsentPut: [ Dictionary new ])
		                at: aMediEvent
		                ifAbsentPut: [ OrderedCollection new ].
	(destinations includes: anotherMediLTSNode) ifFalse: [ destinations add: anotherMediLTSNode ].
	^ anotherMediLTSNode
]

{ #category : 'enumerating' }
MediLabelledTransitionSystem >> atNode: aMediLTSNode eventsAndDestinationsDo: aBlock [

	transitions
		at: aMediLTSNode
		ifPresent: [ :eventToNode |
		eventToNode keysAndValuesDo: [ :event :dests | dests do: [ :dest | aBlock value: event value: dest ] ] ]
]

{ #category : 'removing' }
MediLabelledTransitionSystem >> forgetProcesses [

	processes removeAll
]

{ #category : 'enumerating' }
MediLabelledTransitionSystem >> generateMermaidStateDiagram [

	^ String streamContents: [ :stream | self generateMermaidStateDiagramOn: stream ]
]

{ #category : 'enumerating' }
MediLabelledTransitionSystem >> generateMermaidStateDiagramOn: aStream [

	| pid nodeIds |
	pid := 0.
	aStream
		nextPutAll: 'stateDiagram-v2';
		cr.
	nodeIds := Dictionary new: nodes size.
	nodes withIndexDo: [ :node :index |
			| id |
			id := 'S' , index printString.
			nodeIds at: node put: id.
			processes at: node ifPresent: [ :process |
					aStream
						nextPutAll: id;
						nextPutAll: ' : '.
					process printOn: aStream.
					aStream cr ] ].
	startNodes do: [ :node |
			aStream
				nextPutAll: '[*] --> ';
				nextPutAll: (nodeIds at: node);
				cr ].
	self transitionsDo: [ :pre :event :post |
			aStream
				nextPutAll: (nodeIds at: pre);
				nextPutAll: ' --> ';
				nextPutAll: (nodeIds at: post);
				nextPutAll: ' : '.
			event printOn: aStream.
			aStream cr ]
]

{ #category : 'accessing' }
MediLabelledTransitionSystem >> indexAtNode: aMediLTSNode [

	^ nodes indexOf: aMediLTSNode
]

{ #category : 'initialization' }
MediLabelledTransitionSystem >> initialize [

	super initialize.
	nodes := OrderedCollection new.
	startNodes := OrderedCollection new.
	transitions := Dictionary new.
	processes := Dictionary new
]

{ #category : 'enumerating' }
MediLabelledTransitionSystem >> nodesDo: aBlock [

	nodes do: aBlock
]

{ #category : 'accessing' }
MediLabelledTransitionSystem >> numberOfNodes [

	^ nodes size
]

{ #category : 'enumerating' }
MediLabelledTransitionSystem >> startNodesDo: aBlock [

	startNodes do: aBlock
]

{ #category : 'enumerating' }
MediLabelledTransitionSystem >> transitionsDo: aBlock [

	transitions keysAndValuesDo: [ :pre :dict |
		dict keysAndValuesDo: [ :event :posts | posts do: [ :post | aBlock value: pre value: event value: post ] ] ]
]
