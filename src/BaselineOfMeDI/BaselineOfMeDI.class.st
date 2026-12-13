Class {
	#name : 'BaselineOfMeDI',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfMeDI',
	#package : 'BaselineOfMeDI'
}

{ #category : 'baselines' }
BaselineOfMeDI >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec
				package: 'MeDI-Core';
				package: 'MeDI-Tests' with: [ spec requires: #( 'MeDI-Core' ) ];
				group: 'default' with: #( 'MeDI-Core' 'MeDI-Tests' ) ]
]
