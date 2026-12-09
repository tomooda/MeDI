Class {
	#name : 'MediParameterTest',
	#superclass : 'TestCase',
	#instVars : [
		'x',
		'y'
	],
	#category : 'MeDI-Core-Tests',
	#package : 'MeDI-Core',
	#tag : 'Tests'
}

{ #category : 'running' }
MediParameterTest >> setUp [

	x := MediParameter identifier: #x.
	y := MediParameter identifier: #y
]

{ #category : 'running' }
MediParameterTest >> testEquality [

	self assert: x equals: x copy.
	self deny: x equals: y
]

{ #category : 'running' }
MediParameterTest >> testHash [

	self assert: x hash equals: x copy hash.
	self assert: y hash equals: y copy hash
]

{ #category : 'running' }
MediParameterTest >> testIfMediParameterOtherwise [

	self assert: (x ifMediParameter: [ :symbol | symbol ] otherwise: [ :obj | nil ]) equals: #x.
	self assert: (1 ifMediParameter: [ :symbol | nil ] otherwise: [ :obj | obj + 1 ]) equals: 2
]
