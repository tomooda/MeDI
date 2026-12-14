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

The scheduler model runs `n` programs concurrently. Each program emits `start(pid)`, then `end(pid)`, and repeats. The scheduler synchronizes on `start` events and grants turns to program IDs in round-robin order.

```smalltalk
| n script explorer |
n := 2.
script := MediScript with: [ :m |
	| start end program schedule |
	m channel: { #start. #end }.
	start := m e: #start.
	end := m e: #end.
	program := m p: #Program.
	schedule := m p: #Schedule.
	m
		process: #Program def: [ :pid | start ~ { pid } -> (end ~ { pid }) -> (program ~ { pid }) ];
		process: #Schedule def: [ :pid | start ~ { pid } -> (schedule ~ { (pid \\ n + 1) }) ];
		process: #System
		def: ((1 to: n) inject: m stop into: [ :concurrent :i | concurrent // (program ~ { i }) ]) < { #start } > (schedule ~ { 1 })
].

explorer := script explorer.
explorer generateMermaidStateDiagram: (script p: #System).
```

The MeDI definition above is intended to describe the same behavior as the following CSP_M expression:

```csp
n = 2
channel start, end : Int

Program(pid) = start!pid -> end!pid -> Program(pid)
Schedule(pid) = start!pid -> Schedule(pid % n + 1)
System = (||| i : {1..n} @ Program(i)) [| {|start|} |] Schedule(1)
```

For example, the explorer generates the following state diagram. Each state is labeled with its process expression, and each transition is labeled with the event that occurs:

```mermaid
stateDiagram-v2
S1:start.1 -> (end.1 -> #Program(1)) // (start.2 -> (end.2 -> #Program(2)))<{start}>(start.1 -> #Schedule(2))
S2:end.1 -> #Program(1) // (start.2 -> (end.2 -> #Program(2)))<{start}>(start.2 -> #Schedule(1))
S1 --> S2 : start.1
S3:start.1 -> (end.1 -> #Program(1)) // (start.2 -> (end.2 -> #Program(2)))<{start}>(start.2 -> #Schedule(1))
S2 --> S3 : end.1
S4:end.1 -> #Program(1) // (end.2 -> #Program(2))<{start}>(start.1 -> #Schedule(2))
S2 --> S4 : start.2
S5:start.1 -> (end.1 -> #Program(1)) // (end.2 -> #Program(2))<{start}>(start.1 -> #Schedule(2))
S3 --> S5 : start.2
S4 --> S5 : end.1
S6:end.1 -> #Program(1) // (start.2 -> (end.2 -> #Program(2)))<{start}>(start.1 -> #Schedule(2))
S4 --> S6 : end.2
S7:end.1 -> #Program(1) // (end.2 -> #Program(2))<{start}>(start.2 -> #Schedule(1))
S5 --> S7 : start.1
S5 --> S1 : end.2
S6 --> S1 : end.1
S8:start.1 -> (end.1 -> #Program(1)) // (end.2 -> #Program(2))<{start}>(start.2 -> #Schedule(1))
S7 --> S8 : end.1
S7 --> S2 : end.2
S8 --> S3 : end.2
```

## DSL

MeDI represents a CSP-style process with ordinary Pharo objects and messages; it does not parse CSP source text. A model is written as ordinary Pharo expressions inside the block passed to `MediScript`. The block argument, `m`, provides methods for declaring channels and processes and for constructing events and process expressions.

The operators below build process objects directly. Declare channels on the script, then use `m e:` to create events on those channels.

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

An event prefix such as `start ~ { pid } -> P` uses an event carrying a field value. In the scheduler, `//` interleaves the program instances, while `< { #start } >` requires each `start` event to synchronize with the scheduler process. The `?` operator is for input prefixes: it takes a block whose argument receives the input value and whose result is the continuation process.

See `MediScript class>>exampleScheduler` and `exampleScheduler:` in `src/MeDI-Core/MediScript.class.st` for a larger model. `MediExplorer class>>exampleSchedulerStateDiagram:` demonstrates generating a Mermaid state diagram.

## License

MeDI is distributed under the MIT License. See [LICENSE](LICENSE).
