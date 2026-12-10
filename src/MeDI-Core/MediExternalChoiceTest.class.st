Class {
	#name : 'MediExternalChoiceTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediExternalChoiceTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'tests' }
MediExternalChoiceTest >> testAcceptableEventsDo [

	| e1 e2 p e3 e4 q events |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	e3 := m e: #e3.
	e4 := m e: #e4.
	q := m e: #Q.
	events := Array streamContents: [ :stream | (e1 -> e2 -> p) | (e3 -> e4 -> q) acceptableEventsDo: [ :e | stream nextPut: e ] ].
	self assert: events equals: {
			e1.
			e3 }
]

{ #category : 'tests' }
MediExternalChoiceTest >> testAcceptsEvent [

	| stop e1 e2 e3 |
	stop := m stop.
	e1 := m e: #e1.
	e2 := m e: #e2.
	e3 := m e: #e3.
	self assert: (e1 -> stop | (e2 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop | (e2 -> stop) acceptsEvent: e2).
	self deny: (e1 -> stop | (e2 -> stop) acceptsEvent: e3)
]

{ #category : 'tests' }
MediExternalChoiceTest >> testEquality [

	| p q r |
	p := m p: #P.
	q := m p: #Q.
	r := m p: #R.
	self deny: p | q identicalTo: p | q.
	self assert: p | q equals: p | q.
	self deny: p | q equals: q | p.
	self deny: p | q equals: p | r.
	self deny: p | q equals: r | q
]

{ #category : 'tests' }
MediExternalChoiceTest >> testHash [

	| p q |
	p := m p: #P.
	q := m p: #Q.
	self assert: (p | q) hash equals: (p | q) hash
]

{ #category : 'tests' }
MediExternalChoiceTest >> testReduceWith [

	| e1 skip stop p q r |
	e1 := m e: #e1.
	stop := m stop.
	p := e1 -> stop.
	q := e1 -> skip.
	r := p | q.
	self assert: (r reduceWith: m) identicalTo: r.
	self assert: (p | stop reduceWith: m) identicalTo: p.
	self assert: (stop | p reduceWith: m) identicalTo: p.
	self assert: (stop | stop reduceWith: m) identicalTo: stop
]
