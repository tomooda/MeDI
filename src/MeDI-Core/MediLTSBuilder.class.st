Class {
	#name : 'MediLTSBuilder',
	#superclass : 'Object',
	#instVars : [
		'process',
		'namespace',
		'lts'
	],
	#category : 'MeDI-Core-Labelled Transition System',
	#package : 'MeDI-Core',
	#tag : 'Labelled Transition System'
}

{ #category : 'accessing' }
MediLTSBuilder >> build [

	| explorer nodes start startNode |
	explorer := MediProcessExplorer new.
	namespace shareNamespaceWith: explorer.
	nodes := Dictionary new.
	start := process reduceWith: explorer.
	startNode := nodes at: start put: MediLTSNode new.
	lts
		addNode: startNode process: start;
		addStartNode: startNode.
	explorer startWith: start do: [ :pre :event :post |
			| preNode postNode |
			preNode := nodes at: pre ifAbsentPut: [
					           | node |
					           node := MediLTSNode new.
					           lts addNode: node process: pre.
					           node ].
			postNode := nodes at: post ifAbsentPut: [
					            | node |
					            node := MediLTSNode new.
					            lts addNode: node process: post.
					            node ].
			lts addTransitionFrom: preNode event: event to: postNode ].
	^ lts
]

{ #category : 'initialization' }
MediLTSBuilder >> initialize [

	super initialize.
	lts := MediLabelledTransitionSystem new
]

{ #category : 'accessing' }
MediLTSBuilder >> lts [

	^ lts
]

{ #category : 'accessing' }
MediLTSBuilder >> lts: aMediLabelledTransitionSystem [

	lts := aMediLabelledTransitionSystem
]

{ #category : 'accessing' }
MediLTSBuilder >> namespace [

	^ namespace
]

{ #category : 'accessing' }
MediLTSBuilder >> namespace: aMediNamespace [

	namespace := aMediNamespace
]

{ #category : 'accessing' }
MediLTSBuilder >> process [

	^ process
]

{ #category : 'accessing' }
MediLTSBuilder >> process: aMediProcess [

	process := aMediProcess
]
