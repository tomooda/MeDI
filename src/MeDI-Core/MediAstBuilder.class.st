"
# Syntax

I accept the following expressions.
```
Medi
* #P~{#x} ==> #eventA~{#x}!4 -> (#eventB?#y -> #STOP)
* #Q ==> #eventB!1 -> STOP | #STOP
* #R ==> #P~{1} <{#eventB}> #Q
```
"
Class {
	#name : 'MediAstBuilder',
	#superclass : 'Object',
	#instVars : [
		'values',
		'processes',
		'leftHandSide',
		'rightHandSide',
		'state',
		'leftHandSideParameters'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'DSL' }
MediAstBuilder >> * aSymbol [

	leftHandSide := aSymbol asMediProcess.
	self leftHandSideMode
]

{ #category : 'parsing states' }
MediAstBuilder >> ifLeftHandSideMode: aBlock [

	^ state = #leftHandSide ifTrue: aBlock
]

{ #category : 'parsing states' }
MediAstBuilder >> leftHandSideMode [

	state := #leftHandSide
]

{ #category : 'signaling' }
MediAstBuilder >> multipleParametersDeclarationError [

	^ self error: 'Parameters declaration appeared twice in a left-hand side'
]

{ #category : 'DSL' }
MediAstBuilder >> ~ anArrayOfSymbol [

	self ifLeftHandSideMode: [
		leftHandSideParameters
			ifNil: [ leftHandSideParameters := anArrayOfSymbol ]
			ifNotNil: [ self multipleParametersDeclarationError ] ]
]
