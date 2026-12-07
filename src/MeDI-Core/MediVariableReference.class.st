Class {
	#name : 'MediVariableReference',
	#superclass : 'MediExpression',
	#instVars : [
		'identifier'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediVariableReference >> identifier [

	^ identifier
]

{ #category : 'accessing' }
MediVariableReference >> identifier: aSymbol [

	identifier := aSymbol
]
