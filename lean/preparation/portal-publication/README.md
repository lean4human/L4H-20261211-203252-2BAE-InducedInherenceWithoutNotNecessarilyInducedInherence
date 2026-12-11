# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Induced inherence without NNI inherence

## Original statement

    Does there exist a two-rooted graph $(H,s,t)$ that is inherent in the induced sense and fails to be inherent in the not necessarily induced (NNI) sense?

## Source or original work

    Vladimir Gurvich, Matjaž Krnc, Martin Milanič, and Mikhail Vyalyi. Non-induced inherent graphs. 2026 preprint. Section Eight, Question Eight dot Six, printed page twenty-five.

## Definitions and assumptions

    All graphs are finite and simple. The roots $s$ and $t$ may coincide. They are ordered so that $d_H(s)\le d_H(t)$. The pattern $H$ and the host $G$ may be disconnected.
    
    A copy of $(H,s,t)$ in $G$ is specified by an injective map $f\colon V(H)\to V(G)$ with roots $f(s)$ and $f(t)$. An NNI copy preserves adjacency. An induced copy preserves both adjacency and nonadjacency.
    
    An extension has distinct new vertices $x,y\in V(G)\setminus f(V(H))$ adjacent to $f(s)$ and $f(t)$, respectively. In the induced setting, $x$ and $y$ are nonadjacent and each has only its designated root as a neighbor in the copy. An NNI extension is closable if there is a path in $G$ from $x$ to $y$ outside $f(V(H))$. An induced extension is closable if there is such a path whose internal vertices lie outside the closed neighborhood of $f(V(H))$.
    
    A copy is avoidable in the chosen setting if all its extensions in that setting are closable. This includes a copy with no extensions. The two-rooted graph is inherent in that setting if every host containing a copy in that setting contains an avoidable copy in the same setting.
