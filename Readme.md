## Wick ALF: a basic wick contractor for wick decomposition of observables.

This is a basic Wick contractor for use with the ALF library, I hope this is going to be less error prone and less convenient.

## tl;dr version
![spin correlation](demo_files/tldr.png){width=50%}

## Detailed intro

1. The package is called WickALF.wl which must first be included as follows

   ` ``PrependTo[$Path, "/home/sounak/Codes2/WickALF"];`
    `<< WickALF`` `

2. Tell WickALF that a particular symbol is a fermion as opposed to a scalar symbol 

` addFermion[c] `

3. Construct whatever operators you may want to use. Fermions are specified using two subscripts as $c_{i,\alpha}$.
   $i$ is intended to denote the orbital (physical site or momentum, say) while $\alpha$ would index either the flavour or the $SUN$ colour.

4. Hermitian conjugates are specified by the Mathematica function `SuperDagger`. `SuperDagger[c]` automatically displays as $c^{\dagger}$. In Mathematica,
you can also directly input the superscript dagger by typing `esc` dg `esc`. Or You could type SuperDagger[c] or even Dag[c].

5. Operator products are denoted by  `CenterDot`, to distinguish by scalar products. CenterDot[A,B] displays as $A \cdot B$. In Mathematica, you can use 
  `esc` . `esc` to get the CenterDot. 
