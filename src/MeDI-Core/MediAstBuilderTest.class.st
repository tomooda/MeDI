Class {
	#name : 'MediAstBuilderTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediAstBuilderTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'tests' }
MediAstBuilderTest >> testChannel [

	m channel: #e.
	self assert: (m hasChannel: #e)
]

{ #category : 'tests' }
MediAstBuilderTest >> testE [

	| event |
	self deny: (m hasChannel: #e).
	event := m e: #e.
	self deny: (m hasChannel: #e).
	self assert: event channel identicalTo: #e.
	self assert: event fields isNil.
	self assert: event communicationFields isNil
]

{ #category : 'tests' }
MediAstBuilderTest >> testEvent [

	self deny: (m hasChannel: #e).
	m event: #e.
	self assert: (m hasChannel: #e)
]

{ #category : 'tests' }
MediAstBuilderTest >> testHasChannel [

	self deny: (m hasChannel: #e1).
	self deny: (m hasChannel: #e2).
	m event: #e1.
	self assert: (m hasChannel: #e1).
	self deny: (m hasChannel: #e2)
]

{ #category : 'tests' }
MediAstBuilderTest >> testHasProcess [

	self deny: (m hasProcess: #Q).
	self deny: (m hasProcess: #R).
	m process: #Q def: (m p: #P).
	self assert: (m hasProcess: #Q).
	self deny: (m hasProcess: #R)
]

{ #category : 'tests' }
MediAstBuilderTest >> testP [

	| process |
	self deny: (m hasProcess: #P).
	process := m p: #P.
	self deny: (m hasProcess: #P).
	self assert: process class identicalTo: MediProcessName.
	self assert: process identifier identicalTo: #P.
	self assert: process arguments isNil
]

{ #category : 'tests' }
MediAstBuilderTest >> testProcessAt [

	| p qx q1 |
	p := m p: #P.
	m process: #Q def: [ :x | p ].
	qx := m processAt: #Q.
	q1 := qx value: 1.
	self assert: q1 equals: p.
	self should: [ m processAt: #Quuux ] raise: KeyNotFound
]

{ #category : 'tests' }
MediAstBuilderTest >> testProcessDef [

	| stop p q |
	stop := m stop.
	m process: #P def: stop.
	p := m processAt: #P.
	self assert: p equals: stop.
	m process: #Q def: [ :x | (m e: #e) ~ { x } -> stop ].
	q := (m processAt: #Q) value: 1.
	self assert: q event channel equals: #e.
	self assert: q event fields equals: { 1 }
]

{ #category : 'tests' }
MediAstBuilderTest >> testV [

	| variable |
	variable := m v: #x.
	self assert: variable class identicalTo: MediVariable.
	self assert: variable identifier identicalTo: #x
]
