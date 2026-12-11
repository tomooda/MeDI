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
	channels add: #e1.
	self assert: (fixture hasChannel: #e1).
	self deny: (fixture hasChannel: #e2)
]

{ #category : 'tests' }
TMediNamespaceTest >> testHasProcess [

	self deny: (fixture hasProcess: #Q).
	self deny: (fixture hasProcess: #R).
	processes at: #Q put: (fixture p: #P).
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

	processes at: #Q put: fixture stop.
	self assert: (fixture processAt: #Q) equals: fixture stop.
	self should: [ fixture processAt: #Quuux ] raise: KeyNotFound
]
