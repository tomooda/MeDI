# MeDI

![MeDI logo](images/MeDI-logo-240x240.png)

MeDI (Messaging Design and Inspection) is a tiny process algebra library for [Pharo](https://pharo.org/). It provides a parserless DSL for describing communicating processes, composing them, and exploring their possible state transitions.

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
	m process: #Server def:
		request ? [ :received |
			reply ! { received + 1 } -> m stop ].
].

explorer := script explorer.
explorer startWith: (script p: #Server) limit: 100 do: [ :before :event :after |
	Transcript
		show: before printString;
		show: ' -- ';
		show: event printString;
		show: ' --> ';
		show: after printString;
		cr ].
```

The MeDI definition above is intended to describe the same behavior as the following CSP_M expression:

```csp
channel request, reply : Int

Server = request?received -> reply!(received + 1) -> STOP
```

## DSL

MeDI represents a CSP-style process with ordinary Pharo objects and messages; it does not parse CSP source text. A model is written as ordinary Pharo expressions inside the block passed to `MediScript`. The block argument, `m`, provides methods for declaring channels and processes and for constructing events and process expressions.

For example, this CSP_M process waits for either a request or a quit event. A request receives an integer, replies with the integer plus one, and stops:

```csp
channel request, reply : Int
channel quit

Server = request?n -> reply!(n + 1) -> STOP [] quit -> STOP
```

This can be defined with `MediScript` as follows:

```smalltalk
MediScript with: [ :m |
	| request reply quit |
	m channel: { #request. #reply. #quit }.
	request := m e: #request.
	reply := m e: #reply.
	quit := m e: #quit.
	m process: #Server def:
		((request ? [ :n | reply ! { n + 1 } -> m stop ]) |
		 (quit -> m stop)).
]
```

The operators below build process objects directly. Declare a channel on the script, then use `m e:` to create an event on that channel.

| CSP_M expression | MeDI expression |
| --- | --- |
| `STOP` | `m stop` |
| `SKIP` | `m skip` |
| `a -> P` | `(m e: #a) -> P` |
| `c?x -> P` | `(m e: #c) ? [ :x \| P ]` |
| `c!v -> P` | `(m e: #c) ! { v } -> P` |
| `P [] Q` (external choice) | `P \| Q` |
| `P ; Q` (sequential composition) | `P >> Q` |
| `P \|\|\| Q` (interleaving) | `P // Q` |
| `P [\|{\|channels\|}\|] Q` (parallel composition) | `P <{#channel}> Q` |

In the DSL, `?` and `!` are Pharo binary messages on an event, while `|`, `>>`, and `//` are messages on process objects. Parentheses make the intended grouping explicit. MeDI also supports channel synchronization with `P < { #channel } > Q`.

The input field is a bit tricky. The block closure after the `?` mark should contain a process instead of the prefix operator `->`.

See `MediScript class>>exampleScheduler` and `exampleScheduler:` in `src/MeDI-Core/MediScript.class.st` for a larger model. `MediExplorer class>>exampleSchedulerStateDiagram:` demonstrates generating a Mermaid state diagram.

## License

MeDI is distributed under the MIT License. See [LICENSE](LICENSE).
