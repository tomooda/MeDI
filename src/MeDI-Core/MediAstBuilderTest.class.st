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
MediAstBuilderTest >> testProcessAtIfPresent [

	| p q x |
	p := m p: #P.
	m process: #Q params: #( x ) def: p.
	q := m processAt: #Q ifPresent: [ :params :process | process ].
	x := m processAt: #Q ifPresent: [ :params :process | params ].
	self assert: q equals: p.
	self assert: x isArray.
	self assert: x size equals: 1.
	self assert: x first identifier equals: #x.
	m processAt: #Quuux ifPresent: [ :params :process | self fail ]
]

{ #category : 'tests' }
MediAstBuilderTest >> testProcessDef [

	| p q r x |
	p := m p: #P.
	m process: #Q def: p.
	q := m processAt: #Q ifPresent: [ :params :process | process ].
	self assert: q equals: p.
	m process: [ :x | #R ] def: p.
	r := m processAt: #R ifPresent: [ :params :process | process ].
	x := m processAt: #R ifPresent: [ :params :process | params ].
	self assert: r equals: p.
	self assert: x isArray.
	self assert: x size equals: 1.
	self assert: x first identifier equals: #x
]

{ #category : 'tests' }
MediAstBuilderTest >> testProcessParamsDef [

	| p q xy |
	p := m p: #P.
	m process: #Q params: #( x y ) def: p.
	q := m processAt: #Q ifPresent: [ :params :process | process ].
	xy := m processAt: #Q ifPresent: [ :params :process | params ].
	self assert: q equals: p.
	self assert: xy isArray.
	self assert: xy size equals: 2.
	self assert: xy first identifier equals: #x.
	self assert: xy second identifier equals: #y
]

{ #category : 'tests' }
MediAstBuilderTest >> testV [

	| variable |
	variable := m v: #x.
	self assert: variable class identicalTo: MediVariable.
	self assert: variable identifier identicalTo: #x
]
