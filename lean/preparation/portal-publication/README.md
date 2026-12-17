# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhang’s sufficient construction for equilateral tilings with 120-degree tiles

## Original statement

    Set
    $$M=3\left\lceil\frac{c^2-a-b}{ab}\right\rceil.$$
    For every integer $m\ge M$, the length $mab$ is equiconstructible by $(a,b,c)$. More precisely, there is an equilateral triangle of side length $mab$ tiled by exactly $m^2ab$ congruent copies of the tile.

## Source or original work

    Yan X Zhang, Tiling Triangles with 120-degree Angles, arXiv:2512.22696v4, posted April 4, 2026. Section 3.1, Theorem 4 and the preceding definition of equiconstructibility, p. 5. Figure 5 is on p. 6. The tile normalization is in Section 2.1, p. 3.

## Definitions and assumptions

    Let $a,b,c$ be pairwise coprime positive integers satisfying $c^2=a^2+b^2+ab$. The tile has side lengths $a,b,c$, and the angle opposite $c$ is $2\pi/3$ by the law of cosines.
    
    All triangles are nondegenerate closed triangles in the Euclidean plane $\mathbb{R}^2$. A tiling consists of finitely many congruent copies of the tile with pairwise disjoint interiors whose union is the outer triangle. Reflected copies are allowed.
    
    A positive length $X$ is equiconstructible by $(a,b,c)$ if an equilateral triangle of side length $X$ admits such a tiling.
