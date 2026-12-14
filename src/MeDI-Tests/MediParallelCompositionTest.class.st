Class {
	#name : 'MediParallelCompositionTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Tests',
	#package : 'MeDI-Tests'
}

{ #category : 'running' }
MediParallelCompositionTest >> setUp [

	m := MediScript new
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
MediParallelCompositionTest >> testAfterEventDo_parallel [

	| e1 e2 p e3 e4 q posts |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	e3 := m e: #e3.
	e4 := m e: #e4.
	q := m p: #Q.
	posts := [ :process :event |
	         (Array streamContents: [ :stream | process afterEvent: event do: [ :post | stream nextPut: post ] ]) asSet ].
	self assert: (posts value: e1 -> e2 -> p // (e3 -> e4 -> q) value: e1) equals: { (e2 -> p // (e3 -> e4 -> q)) } asSet.
	self assert: (posts value: e1 -> e2 -> p // (e3 -> e4 -> q) value: e3) equals: { (e1 -> e2 -> p // (e4 -> q)) } asSet.
	self assert: (posts value: e1 -> e2 -> p // (e1 -> e3 -> q) value: e1) equals: {
			(e2 -> p // (e1 -> e3 -> q)).
			(e1 -> e2 -> p // (e3 -> q)) } asSet.
	self assert: (posts value: m tau -> e1 -> p // (e2 -> e3 -> q) value: m tau) equals: { (e1 -> p // (e2 -> e3 -> q)) } asSet.
	self assert: (posts value: m tau -> e1 -> p // (e2 -> e3 -> q) value: e1) equals: {  } asSet.
	self assert: (posts value: m tau -> e1 -> p // (e2 -> e3 -> q) value: e2) equals: { (m tau -> e1 -> p // (e3 -> q)) } asSet.
	self assert: (posts value: m skip // (e1 -> p) value: m tick) equals: {  } asSet.
	self assert: (posts value: e1 -> p // m skip value: m tick) equals: {  } asSet.
	self assert: (posts value: m skip // m skip value: m tick) equals: { (m stop // m stop) } asSet
]

{ #category : 'tests' }
MediParallelCompositionTest >> testAfterEventDo_sync [

	| e1 e2 p e3 e4 q posts |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	e3 := m e: #e3.
	e4 := m e: #e4.
	q := m p: #Q.
	posts := [ :process :event |
	         (Array streamContents: [ :stream | process afterEvent: event do: [ :post | stream nextPut: post ] ]) asSet ].
	self assert: (posts value: e1 -> e2 -> p < { #e1 } > (e3 -> e4 -> q) value: e1) equals: {  } asSet.
	self assert: (posts value: e1 -> e2 -> p < { #e3 } > (e3 -> e4 -> q) value: e3) equals: {  } asSet.
	self assert: (posts value: e1 -> e2 -> p < { #e1 } > (e1 -> e3 -> q) value: e1) equals: { (e2 -> p < { #e1 } > (e3 -> q)) } asSet.
	self assert: (posts value: e1 -> e2 -> p < { #e4 } > (e1 -> e3 -> q) value: e1) equals: {
			(e2 -> p < { #e4 } > (e1 -> e3 -> q)).
			(e1 -> e2 -> p < { #e4 } > (e3 -> q)) } asSet.
	self
		assert: (posts value: m tau -> e1 -> p < { #e1 } > (e2 -> e3 -> q) value: e2)
		equals: { (m tau -> e1 -> p < { #e1 } > (e3 -> q)) } asSet.
	self assert: (posts value: m skip < { #e2 } > (e1 -> p) value: m tick) equals: {  } asSet.
	self assert: (posts value: e1 -> p < { #e2 } > m skip value: m tick) equals: {  } asSet.
	self assert: (posts value: m skip < { #e1 } > m skip value: m tick) equals: { (m stop < { #e1 } > m stop) } asSet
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
