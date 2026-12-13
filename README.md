# MeDI

![MeDI logo](images/MeDI-logo-240x240.png)

MeDI (Message Design and Inspection) is a tiny process algebra library for [Pharo](https://pharo.org/). It provides a parserless DSL for describing communicating processes, composing them, and exploring their possible state transitions.

## Features

- Event prefixes, including output events and input events with bound values
- Sequential composition, external choice, interleaving, and channel synchronization
- Named process definitions and reusable scripts
- Bounded transition exploration and Mermaid state diagram generation

## Install

In Pharo, evaluate the following in a Playground to load the source and tests.

```smalltalk
Metacello new
	baseline: 'MeDI';
	repository: 'github://tomooda/MeDI:main/src';
	load.
```

To install through Iceberg's interface, clone `tomooda/MeDI` from GitHub, then load the `BaselineOfMeDI` baseline from the repository's `src` directory.

## Quick start

Build a small process script and explore its transitions:

```smalltalk
| script explorer |
script := MediScript with: [ :m |
	| request reply |
	m channel: { #request. #reply }.
	request := m e: #request.
	reply := m e: #reply.
	m process: #Server def: [ :value |
		request ? [ :received |
			reply ! { received } -> m stop ] ].
].

explorer := script explorer.
explorer startWith: ((script p: #Server) ~ { 42 }) limit: 100 do: [ :before :event :after |
	Transcript
		show: before printString;
		show: ' -- ';
		show: event printString;
		show: ' --> ';
		show: after printString;
		cr ].
```

The DSL uses ordinary Pharo messages. `->` prefixes a process with an event, `?` describes an input prefix, and `!` describes an output. `;` sequences processes, `|` forms an external choice, and `//` interleaves processes. Use `< { #channel } >` to synchronize parallel processes on a channel. The namespace DSL also provides `m stop`, `m skip`, and `m tick`.

For example, a process that outputs a value and then stops can be written as:

```smalltalk
MediScript with: [ :m |
	| done |
	m channel: #done.
	done := m e: #done.
	m process: #Worker def: (done ! { 1 } -> m stop).
]
```

See `MediScript class>>exampleScheduler` and `exampleScheduler:` in `src/MeDI-Core/MediScript.class.st` for a larger model. `MediExplorer class>>exampleSchedulerStateDiagram:` demonstrates generating a Mermaid state diagram.

## License

MeDI is distributed under the MIT License. See [LICENSE](LICENSE).
