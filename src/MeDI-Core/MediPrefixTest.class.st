Class {
	#name : 'MediPrefixTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediPrefixTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'running' }
MediPrefixTest >> testAcceptableEventsDo [

	| e1 e2 p events |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	events := Array streamContents: [ :stream | e1 -> e2 -> p acceptableEventsDo: [ :e | stream nextPut: e ] ].
	self assert: events equals: { e1 }
]

{ #category : 'running' }
MediPrefixTest >> testAcceptsEvent [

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
MediPrefixTest >> testEquality [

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
MediPrefixTest >> testHash [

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
