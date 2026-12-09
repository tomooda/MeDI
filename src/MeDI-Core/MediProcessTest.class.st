Class {
	#name : 'MediProcessTest',
	#superclass : 'TestCase',
	#instVars : [
		'm',
		'p1',
		'p2',
		'p3',
		'p4'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediProcessTest >> setUp [

	m := MediAstBuilder new.
	p1 := m p: #P4.
	p2 := m p: #P4.
	p3 := m p: #P4.
	p4 := m p: #P4
]

{ #category : 'running' }
MediProcessTest >> testExternalChoice [

	| r |
	r := p1 | p2 | p3 | p4.
	self assert: r class equals: MediExternalChoice.
	self assert: r processes equals: {
			p1.
			p2.
			p3.
			p4 }.
	r := p1 | (p2 | p3) | p4.
	self assert: r class equals: MediExternalChoice.
	self assert: r processes equals: {
			p1.
			p2.
			p3.
			p4 }.
	r := p1 | (p2 | (p3 | p4)).
	self assert: r class equals: MediExternalChoice.
	self assert: r processes equals: {
			p1.
			p2.
			p3.
			p4 }
]

{ #category : 'running' }
MediProcessTest >> testInterleave [

	| r |
	r := p1 // p2.
	self assert: r class equals: MediParallelComposition.
	self assert: r process1 identicalTo: p1.
	self assert: r process2 identicalTo: p2.
	self assert: r channels isNil.
	r := p1 interleave: p2.
	self assert: r class equals: MediParallelComposition.
	self assert: r process1 identicalTo: p1.
	self assert: r process2 identicalTo: p2.
	self assert: r channels isNil
]

{ #category : 'running' }
MediProcessTest >> testSequentialComposition [

	| r |
	r := p1 >> p2 >> p3 >> p4.
	self assert: r class equals: MediSequentialComposition.
	self assert: r processes equals: {
			p1.
			p2.
			p3.
			p4 }.
	r := p1 >> (p2 >> p3) >> p4.
	self assert: r class equals: MediSequentialComposition.
	self assert: r processes equals: {
			p1.
			p2.
			p3.
			p4 }.
	r := p1 >> (p2 >> (p3 >> p4)).
	self assert: r class equals: MediSequentialComposition.
	self assert: r processes equals: {
			p1.
			p2.
			p3.
			p4 }
]

{ #category : 'running' }
MediProcessTest >> testSyncWith [

	| r |
	r := p1 < { #e } > p2.
	self assert: r class equals: MediParallelComposition.
	self assert: r process1 identicalTo: p1.
	self assert: r process2 identicalTo: p2.
	self assert: r channels equals: { #e } asSet.
	r := p1 sync: { #e } with: p2.
	self assert: r class equals: MediParallelComposition.
	self assert: r process1 identicalTo: p1.
	self assert: r process2 identicalTo: p2.
	self assert: r channels equals: { #e } asSet
]
