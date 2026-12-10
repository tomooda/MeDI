Class {
	#name : 'MediAstBuilderTest',
	#superclass : 'TestCase',
	#traits : 'TMediNamespaceTest',
	#classTraits : 'TMediNamespaceTest classTrait',
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediAstBuilderTest >> setUp [

	fixture := MediAstBuilder new.
	self setUpNamespace
]

{ #category : 'tests' }
MediAstBuilderTest >> testChannel [

	fixture channel: #e.
	self assert: (fixture hasChannel: #e)
]

{ #category : 'tests' }
MediAstBuilderTest >> testEvent [

	self deny: (fixture hasChannel: #e).
	fixture event: #e.
	self assert: (fixture hasChannel: #e)
]

{ #category : 'tests' }
MediAstBuilderTest >> testProcessDef [

	| stop p q |
	stop := fixture stop.
	fixture process: #P def: stop.
	p := fixture processAt: #P.
	self assert: p equals: stop.
	fixture process: #Q def: [ :x | (fixture e: #e) ~ { x } -> stop ].
	q := (fixture processAt: #Q) value: 1.
	self assert: q event channel equals: #e.
	self assert: q event fields equals: { 1 }
]
