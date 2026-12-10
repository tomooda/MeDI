Class {
	#name : 'MediParallelCompositionTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediParallelCompositionTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'tests' }
MediParallelCompositionTest >> testAcceptableEventsDo [

	| e1 e2 e3 e4 stop |
	e1 := m e: #e1.
	e2 := m e: #e2.
	e3 := m e: #e3.
	e4 := m e: #e4.
	stop := m stop.
	self
		assert: (Array streamContents: [ :stream | e1 -> stop // (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ])
		equals: {
				e1.
				e2 }.
	self
		assert: (Array streamContents: [ :stream | e1 -> stop // (e1 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e1 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e1 } > (e1 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e1 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e3 } > (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: {
				e1.
				e2 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e1 } > (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e2 } asSet.
	self
		assert:
		(Array streamContents: [ :stream | e1 -> stop < { #e2 } > (e2 -> stop) acceptableEventsDo: [ :e | stream nextPut: e ] ]) asSet
		equals: { e1 } asSet
]

{ #category : 'tests' }
MediParallelCompositionTest >> testAcceptsEvent [

	| e1 e2 e3 e4 stop |
	e1 := m e: #e1.
	e2 := m e: #e2.
	e3 := m e: #e3.
	e4 := m e: #e4.
	stop := m stop.
	self deny: (e1 -> stop // (e2 -> stop) acceptsEvent: e3).
	self assert: (e1 -> stop // (e2 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop // (e2 -> stop) acceptsEvent: e2).
	self assert: (e1 -> stop // (e1 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop < { #e1 } > (e1 -> stop) acceptsEvent: e1).
	self deny: (e1 -> stop < { #e1 } > (e2 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop < { #e1 } > (e2 -> stop) acceptsEvent: e2).
	self assert: (e1 -> stop < { #e3 } > (e2 -> stop) acceptsEvent: e1).
	self assert: (e1 -> stop < { #e3 } > (e2 -> stop) acceptsEvent: e2)
]

{ #category : 'tests' }
MediParallelCompositionTest >> testEquality [

	| p q r e1 e2 |
	p := m p: #P.
	q := m p: #Q.
	r := m p: #R.
	e1 := m e: #e1.
	e2 := m e: #e2.
	self assert: p < { e1 } > q equals: p < { e1 } > q.
	self deny: p < { e1 } > q identicalTo: p < { e1 } > q.
	self deny: p < { e1 } > q equals: r < { e1 } > q.
	self deny: p < { e1 } > q equals: p < { e1 } > r.
	self deny: p < { e1 } > q equals: p < { e2 } > q.
	self assert: p // q equals: p // q.
	self deny: p // q identicalTo: p // q.
	self deny: p // q equals: r // q.
	self deny: p // q equals: p // r
]

{ #category : 'tests' }
MediParallelCompositionTest >> testHash [

	| p q e1 |
	p := m p: #P.
	q := m p: #Q.
	e1 := m e: #e1.
	self assert: (p < { e1 } > q) hash equals: (p < { e1 } > q) hash.
	self assert: (p // q) hash equals: (p // q) hash
]

{ #category : 'tests' }
MediParallelCompositionTest >> testReduceWith [

	| e1 e2 skip stop p |
	e1 := m e: #e1.
	e2 := m e: #e2.
	skip := m skip.
	stop := m stop.
	self assert: ((p := e1 -> skip // (e2 -> skip)) reduceWith: m) identicalTo: p.
	self assert: (stop // (p := e2 -> skip) reduceWith: m) identicalTo: p.
	self assert: ((p := e2 -> skip) // stop reduceWith: m) identicalTo: p
]
