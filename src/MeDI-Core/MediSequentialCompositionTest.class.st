Class {
	#name : 'MediSequentialCompositionTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediSequentialCompositionTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'running' }
MediSequentialCompositionTest >> testAcceptableEventsDo [

	| e1 e2 p e3 e4 q events |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	e3 := m e: #e3.
	e4 := m e: #e4.
	q := m e: #Q.
	events := Array streamContents: [ :stream | e1 -> e2 -> p >> (e3 -> e4 -> q) acceptableEventsDo: [ :e | stream nextPut: e ] ].
	self assert: events equals: { e1 }
]

{ #category : 'running' }
MediSequentialCompositionTest >> testAcceptsEvent [

	| stop e1 e2 e3 |
	stop := m stop.
	e1 := m e: #e1.
	e2 := m e: #e2.
	e3 := m e: #e3.
	self assert: (e1 -> stop >> (e2 -> stop) acceptsEvent: e1).
	self deny: (e1 -> stop >> (e2 -> stop) acceptsEvent: e2).
	self deny: (e1 -> stop >> (e2 -> stop) acceptsEvent: e3)
]
