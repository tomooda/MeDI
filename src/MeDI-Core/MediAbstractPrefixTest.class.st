Class {
	#name : 'MediAbstractPrefixTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediAbstractPrefixTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'running' }
MediAbstractPrefixTest >> testAcceptableEventsDo [

	| e1 e2 p events |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	events := Array streamContents: [ :stream | e1 -> e2 -> p acceptableEventsDo: [ :e | stream nextPut: e ] ].
	self assert: events equals: { e1 }
]

{ #category : 'running' }
MediAbstractPrefixTest >> testAcceptsEvent [

	| e1 e2 e3 stop |
	e1 := m e: #e1.
	e2 := m e: #e2.
	e3 := m e: #e2.
	stop := m stop.
	self assert: (e1 -> e2 -> stop acceptsEvent: e1).
	self deny: (e1 -> e2 -> stop acceptsEvent: e2).
	self deny: (e1 -> e2 -> stop acceptsEvent: e3)
]

{ #category : 'running' }
MediAbstractPrefixTest >> testEquality [

	| e1 e2 p q |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	q := m p: #Q.
	self assert: e1 -> p equals: e1 -> p.
	self deny: e1 -> p equals: e2 -> p.
	self deny: e1 -> p equals: e1 -> q.
	self deny: e1 -> e1 -> p equals: e1 -> e2 -> p
]

{ #category : 'running' }
MediAbstractPrefixTest >> testHash [

	| e1 e2 p q |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	q := m p: #Q.
	self assert: (e1 -> p) hash equals: (e1 -> p) hash.
	self assert: (e2 -> p) hash equals: (e2 -> p) hash.
	self assert: (e1 -> q) hash equals: (e1 -> q) hash.
	self assert: (e1 -> e1 -> p) hash equals: (e1 -> e1 -> p) hash
]

{ #category : 'running' }
MediAbstractPrefixTest >> testReduceWith [

	| e1 stop p |
	e1 := m e: #e1.
	stop := m stop.
	p := e1 -> stop.
	self assert: (p reduceWith: m) identicalTo: p
]
