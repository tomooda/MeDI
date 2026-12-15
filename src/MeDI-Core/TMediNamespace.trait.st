Trait {
	#name : 'TMediNamespace',
	#instVars : [
		'processes',
		'channels'
	],
	#category : 'MeDI-Core-Namespace',
	#package : 'MeDI-Core',
	#tag : 'Namespace'
}

{ #category : 'namespace' }
TMediNamespace >> copyNamespaceTo: aMediNamespace [

	aMediNamespace setChannels: channels copy processes: processes copy
]

{ #category : 'DSL' }
TMediNamespace >> e: aSymbol [

	^ MediEvent channel: aSymbol
]

{ #category : 'converting' }
TMediNamespace >> explorer [

	| explorer |
	explorer := MediProcessExplorer new.
	self shareNamespaceWith: explorer.
	^ explorer
]

{ #category : 'testing' }
TMediNamespace >> hasChannel: aSymbol [

	^ channels includes: aSymbol
]

{ #category : 'testing' }
TMediNamespace >> hasProcess: aSymbol [

	^ processes includesKey: aSymbol
]

{ #category : 'initialization' }
TMediNamespace >> initializeNamespace [

	channels := IdentitySet new.
	processes := IdentityDictionary new
]

{ #category : 'namespace' }
TMediNamespace >> lstAt: aSymbol [

	^ MediLTSBuilder new
		  namespace: self;
		  process: (processes at: aSymbol);
		  build
]

{ #category : 'DSL' }
TMediNamespace >> p: aSymbol [

	^ MediProcessName identifier: aSymbol asSymbol
]

{ #category : 'namespace' }
TMediNamespace >> processAt: aSymbol [

	^ processes at: aSymbol
]

{ #category : 'private' }
TMediNamespace >> setChannels: anIdentitySet processes: anIdentityDictionary [

	channels := anIdentitySet.
	processes := anIdentityDictionary
]

{ #category : 'namespace' }
TMediNamespace >> shareNamespaceWith: aMediNamespace [

	aMediNamespace setChannels: channels processes: processes
]

{ #category : 'DSL' }
TMediNamespace >> skip [

	^ MediSkip current
]

{ #category : 'DSL' }
TMediNamespace >> stop [

	^ MediStop current
]

{ #category : 'DSL' }
TMediNamespace >> tau [

	^ MediTauEvent current
]

{ #category : 'DSL' }
TMediNamespace >> tick [

	^ MediTickEvent current
]
