Class {
	#name : 'MediEventTest',
	#superclass : 'TestCase',
	#instVars : [
		'e',
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediEventTest >> setUp [

	m := MediAstBuilder new.
	e := m e: #e
]

{ #category : 'running' }
MediEventTest >> testEquality [

	self assert: e equals: (m e: #e).
	self deny: e equals: (m e: #e1).
	self assert: e ~ { 1 } equals: (m e: #e) ~ { 1 }.
	self deny: e ~ { 1 } equals: (m e: #e) ~ { 2 }.
	self assert: e ! 1 equals: (m e: #e) ! 1.
	self deny: e ! 1 equals: (m e: #e) ! 2.
	self assert: e ? #x equals: (m e: #e) ? #x.
	self deny: e ? #x equals: (m e: #e) ? #y
]

{ #category : 'tests' }
MediEventTest >> testFields [

	self assert: e fields isNil.
	self assert: (e ~ { 0 }) fields equals: { 0 }.
	self assert: e fields isNil.
	self
		assert: (e ~ {
				 1.
				 #foo.
				 { 'quuux' } }) fields
		equals: {
				1.
				#foo.
				{ 'quuux' } }
]

{ #category : 'running' }
MediEventTest >> testHash [

	self assert: e hash equals: (m e: #e) hash.
	self assert: (e ~ { 1 }) hash equals: ((m e: #e) ~ { 1 }) hash.
	self assert: (e ! 1) hash equals: ((m e: #e) ! 1) hash.
	self assert: (e ? #x) hash equals: ((m e: #e) ? #x) hash
]

{ #category : 'tests' }
MediEventTest >> testInput [

	self assert: e communicationFields isNil.
	self assert: (e ? #x) fields isNil.
	self assert: (e ? #x) communicationFields size equals: 1.
	self assert: (e ? #x) communicationFields first identifier equals: #x.
	self assert: e communicationFields isNil.
	self assert: (e ? #x ? #y) fields isNil.
	self assert: (e ? #x ? #y) communicationFields size equals: 2.
	self assert: (e ? #x ? #y) communicationFields first identifier equals: #x.
	self assert: (e ? #x ? #y) communicationFields second identifier equals: #y.
	self assert: e communicationFields isNil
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
	self assert: (e ~ { 1. 2. 3 }) numFields equals: 3.
	self assert: (e ~ { 1. 2. 3 } ! 4) numFields equals: 4.
	self assert: (e ~ { 1. 2. 3 } ! 4 ? #x) numFields equals: 5
]

{ #category : 'tests' }
MediEventTest >> testOutput [

	self assert: e communicationFields isNil.
	self assert: (e ! 0) fields isNil.
	self assert: (e ! 0) communicationFields size equals: 1.
	self assert: (e ! 0) communicationFields first equals: 0.
	self assert: (e ! 0 ! #symbol) fields isNil.
	self assert: (e ! 0 ! #symbol) communicationFields size equals: 2.
	self assert: (e ! 0 ! #symbol) communicationFields first equals: 0.
	self assert: (e ! 0 ! #symbol) communicationFields second equals: #symbol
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
