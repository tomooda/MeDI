Class {
	#name : 'MediEventTest',
	#superclass : 'TestCase',
	#instVars : [
		'e'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediEventTest >> setUp [

	e := MediEvent channel: #e
]

{ #category : 'tests' }
MediEventTest >> testFields [

	self assert: e fields isNil.
	e ~ { 0 }.
	self assert: e fields equals: { 0 }.
	e ~ {
		1.
		#foo.
		{ 'quuux' } }.
	self assert: e fields equals: {
			1.
			#foo.
			{ 'quuux' } }
]

{ #category : 'tests' }
MediEventTest >> testInput [

	self assert: e communicationFields isNil.
	e ? #x.
	self assert: e fields isNil.
	self assert: e communicationFields size equals: 1.
	self assert: e communicationFields first identifier equals: #x.
	e ? #y.
	self assert: e fields isNil.
	self assert: e communicationFields size equals: 2.
	self assert: e communicationFields first identifier equals: #x.
	self assert: e communicationFields second identifier equals: #y
]

{ #category : 'tests' }
MediEventTest >> testMatches [

	| e1 e12 ea ex |
	e1 := e copy ~ { 1 }.
	e12 := e copy ~ { 1. 2 }.
	ea := e copy ! 'a'.
	ex := e copy ? #x.
	self assert: (e1 matches: e1 copy) equals: true.
	self assert: (e1 matches: e12) equals: nil.
	self assert: (e1 matches: ea) equals: nil.
	self assert: (e1 matches: ex) equals: nil.
	self assert: (ea matches: ex) equals: { (#x -> 'a') }.
	self assert: (ex matches: ea) equals: { (#x -> 'a') }
]

{ #category : 'tests' }
MediEventTest >> testNumFields [

	self assert: e numFields equals: 0.
	e ~ { 1. 2. 3 }.
	self assert: e numFields equals: 3.
	e ! 4.
	self assert: e numFields equals: 4.
	e ? #x.
	self assert: e numFields equals: 5
]

{ #category : 'tests' }
MediEventTest >> testOutput [

	self assert: e communicationFields isNil.
	e ! 0.
	self assert: e fields isNil.
	self assert: e communicationFields size equals: 1.
	self assert: e communicationFields first equals: 0.
	e ! #symbol.
	self assert: e fields isNil.
	self assert: e communicationFields size equals: 2.
	self assert: e communicationFields first equals: 0.
	self assert: e communicationFields second equals: #symbol
]

{ #category : 'tests' }
MediEventTest >> testPrefix [

	| prefix1 prefix2 |
	prefix1 := e -> MediStop current.
	self assert: prefix1 event identicalTo: e.
	self assert: prefix1 process identicalTo: MediStop current.
	prefix2 := e -> e -> MediStop current.
	self assert: prefix2 event identicalTo: e.
	self assert: prefix2 process event identicalTo: e.
	self assert: prefix2 process process identicalTo: MediStop current
]
