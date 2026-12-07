Class {
	#name : 'MediExpressionField',
	#superclass : 'MediField',
	#instVars : [
		'expression'
	],
	#category : 'MeDI-Core',
	#package : 'MeDI-Core'
}

{ #category : 'accessing' }
MediExpressionField >> expression [

	^ expression
]

{ #category : 'accessing' }
MediExpressionField >> expression: aMediExpression [

	expression := aMediExpression
]
