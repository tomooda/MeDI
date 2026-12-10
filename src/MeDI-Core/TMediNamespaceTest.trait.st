Trait {
	#name : 'TMediNamespaceTest',
	#instVars : [
		'fixture',
		'channels',
		'processes'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'initialization' }
TMediNamespaceTest >> setUpNamespace [
	"Call me after creating fixture"

	channels := fixture instVarNamed: #channels.
	processes := fixture instVarNamed: #processes
]

{ #category : 'tests' }
TMediNamespaceTest >> testE [

	| event |
	self deny: (fixture hasChannel: #e).
	event := fixture e: #e.
	self deny: (fixture hasChannel: #e).
	self assert: event channel identicalTo: #e.
	self assert: event fields isNil
]

{ #category : 'tests' }
TMediNamespaceTest >> testHasChannel [

	self deny: (fixture hasChannel: #e1).
	self deny: (fixture hasChannel: #e2).
	fixture event: #e1.
	self assert: (fixture hasChannel: #e1).
	self deny: (fixture hasChannel: #e2)
]

{ #category : 'tests' }
TMediNamespaceTest >> testHasProcess [

	self deny: (fixture hasProcess: #Q).
	self deny: (fixture hasProcess: #R).
	fixture process: #Q def: (fixture p: #P).
	self assert: (fixture hasProcess: #Q).
	self deny: (fixture hasProcess: #R)
]

{ #category : 'tests' }
TMediNamespaceTest >> testP [

	| process |
	self deny: (fixture hasProcess: #P).
	process := fixture p: #P.
	self deny: (fixture hasProcess: #P).
	self assert: process class identicalTo: MediProcessName.
	self assert: process identifier identicalTo: #P.
	self assert: process arguments isNil
]

{ #category : 'tests' }
TMediNamespaceTest >> testProcessAt [

	| p qx q1 |
	p := fixture p: #P.
	fixture process: #Q def: [ :x | p ].
	qx := fixture processAt: #Q.
	q1 := qx value: 1.
	self assert: q1 equals: p.
	self should: [ fixture processAt: #Quuux ] raise: KeyNotFound
]
