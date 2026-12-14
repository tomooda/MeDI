Class {
	#name : 'MediSequentialCompositionTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Tests',
	#package : 'MeDI-Tests'
}

{ #category : 'running' }
MediSequentialCompositionTest >> setUp [

	m := MediScript new
]

{ #category : 'tests' }
MediSequentialCompositionTest >> testAcceptableEvents [

	| e1 e2 p e3 e4 q |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	e3 := m e: #e3.
	e4 := m e: #e4.
	q := m e: #Q.
	self assert: (e1 -> e2 -> p >> (e3 -> e4 -> q)) acceptableEvents equals: { e1 }.
	self assert: (m skip >> p) acceptableEvents equals: { m tick }.
	self assert: (m stop >> p) acceptableEvents equals: {  }
]

{ #category : 'tests' }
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

{ #category : 'tests' }
MediSequentialCompositionTest >> testAfterEventDo [

	| e1 e2 p e3 e4 q posts |
	e1 := m e: #e1.
	e2 := m e: #e2.
	p := m p: #P.
	e3 := m e: #e3.
	e4 := m e: #e4.
	q := m e: #Q.
	posts := [ :process :event |
	         Array streamContents: [ :stream | process afterEvent: event do: [ :pre :e :post | stream nextPut: post ] ] ].
	self assert: (posts value: e1 -> e2 -> p >> (e3 -> e4 -> q) value: e1) equals: { (e2 -> p >> (e3 -> e4 -> q)) }.
	self assert: (posts value: m skip >> p value: m tick) equals: { p }.
	self assert: (posts value: m stop >> p value: m tick) equals: {  }
]

{ #category : 'tests' }
MediSequentialCompositionTest >> testEquality [

	| p q r |
	p := m p: #P.
	q := m p: #Q.
	r := m p: #R.
	self deny: p >> q identicalTo: p >> q.
	self assert: p >> q equals: p >> q.
	self deny: p >> q equals: q >> p.
	self deny: p >> q equals: p >> r.
	self deny: p >> q equals: r >> q
]

{ #category : 'tests' }
MediSequentialCompositionTest >> testHash [

	| p q |
	p := m p: #P.
	q := m p: #Q.
	self assert: (p >> q) hash equals: (p >> q) hash
]

{ #category : 'tests' }
MediSequentialCompositionTest >> testReduceWith [

	| e1 e2 skip stop p |
	e1 := m e: #e1.
	e2 := m e: #e2.
	skip := m skip.
	stop := m stop.
	self assert: ((p := e1 -> skip >> (e2 -> skip)) reduceWith: m) identicalTo: p.
	self assert: (stop >> (e2 -> skip) reduceWith: m) identicalTo: stop
]
