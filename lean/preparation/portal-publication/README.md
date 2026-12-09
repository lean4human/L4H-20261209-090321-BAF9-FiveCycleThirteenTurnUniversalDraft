# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Anholcer et al. Problem 7.4 on universal thirteen-turn drafts on the five-cycle

## Original statement

    Does there exist a fixed picking order of thirteen turns that guarantees envy-freeness up to any good (EFX) along the five-cycle for every positive Borda valuation profile? In the notation of the paper, is $13\in\sigma(C_5)$?

## Source or original work

    Marcin Anholcer, Maciej Bartkowiak, Bartłomiej Bosek, and Jarosław Grytczuk. First in, last out: fair drafts along a line and in the long run. arXiv:2612.02800v1 (2026). DOI 10.48550/arXiv.2612.02800. §7, Problem 7.4 (Menus), second question, “Is 13 ∈ σ(C₅)?” (p. 14).

## Definitions and assumptions

    There are thirteen distinct goods and five agents numbered $1,\ldots,5$ in cycle order, with agents $5$ and $1$ adjacent. Each agent $i$ has a valuation $v_i$ that assigns the goods the scores $1,\ldots,13$ bijectively and values each bundle by the sum of its scores. The agents' valuations range independently over all such bijections.
    
    A picking order names one agent for each turn. Fix it before the valuations are known. Each time an agent is called, she takes her highest-scoring remaining good. Write $X_i$ for the bundle obtained by agent $i$. EFX requires $v_i(X_i)\ge v_i(X_j\setminus\{g\})$ for every ordered pair $(i,j)$ of adjacent agents and every $g\in X_j$. If $X_j$ is empty, there is no good to check in that direction.
