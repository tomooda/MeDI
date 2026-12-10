Class {
	#name : 'MediProcessNameTest',
	#superclass : 'TestCase',
	#instVars : [
		'm'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediProcessNameTest >> setUp [

	m := MediAstBuilder new
]

{ #category : 'tests' }
MediProcessNameTest >> testReduceWith [

	m process: #P def: (m e: #e1) -> m stop.
	self assert: ((m p: #P) reduceWith: m) identicalTo: (m processAt: #P).
	m process: #Q def: [ :x | (m e: #e1) ~ { x } -> m stop ].
	self assert: ((m p: #Q) ~ { 1 } reduceWith: m) equals: (m e: #e1) ~ { 1 } -> m stop
]
