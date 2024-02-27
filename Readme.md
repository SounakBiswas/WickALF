# Wick ALF: a basic wick contractor for wick decomposition of observables.

This is a basic Wick contractor for use with the ALF library, I hope this is going to be less error prone and less convenient. The answers are directly kk

## tl;dr version
![spin correlation](demo_files/tldr.png){width=50%}

## How to

1. The package is called WickALF.wl which must first be included as follows

   ` ``PrependTo[$Path, "/home/sounak/Codes2/WickALF"];`
    `<< WickALF`` `

2. Tell WickALF that a particular symbol is a fermion as opposed to a scalar symbol 

   `addFermion[c] `

   One can add multiple fermion symbols, perhaps to signify spins and electrons, or just electrons on different layers.

3. Construct whatever operators you may want to use. For this one must form products and sums of fermion operators. 
     1. Fermions are specified using two subscripts as $c_{i,\alpha}$. Subscripts can be directly typed by the standard <kbd>ctr</kbd>+<kbd> _ </kbd>.
   $i$ is intended to denote the orbital (physical site or momentum, say) while $\alpha$ would index either the flavour or the $SU(N)$ colour.
     2. Hermitian conjugates are specified by the Mathematica function <kbd>SuperDagger</kbd>. <kbd>SuperDagger</kbd> automatically displays as $c^{\dagger}$. In Mathematica,
you can also directly input dagger in the superscript by typing <kbd>esc</kbd>, <kbd>dg</kbd> and <kbd>esc</kbd>, to the same effect. Or you could torture yourself by typing out <kbd>SuperDagger[c]</kbd> or (after loading WickALF) <kbd>Dag[c]</kbd>.
     3.  Optionally Fermion opertors can carry a time index, specified, like other functional dependences in Mathematica, with a square bracket.
     4.  Operator products are denoted by  `CenterDot`, to distinguish by scalar products. `CenterDot[A,B]` displays as $A \cdot B$. Fortunately, `CenterDot`, is an infix operator in Mathematica, like `Plus` or `Times`, allowing us to directly type in the CenterDot by typing  <kbd>esc<kbd>,<kbd>.</kbd> and  <kbd>esc</kbd> in sequence



4.   Finally, send the operator you formed into `WickD` which carries out the Wick decomposition. Two important things to note here :
    1. All fermions should carry a time index or none should. If there aren't any time indices the answer is calculated in terms of `GR` and `GRC` matrices usually employed in ALF.
    2. If fermions have time indices, they should have only two time indices, <kbd>T</kbd> and <kbd>0</kbd>, as the answer is calculated in terms of the ALF matrices `GTT`, `GT0`, `G0T` and `G00`.
    3. Both kinds of green functions in the results of `WickD` are displayed with three arguments: the first two denote the fermion, and the last denote the flavour/ color. For example the green function GR[i<sub>c</sub>,j<sub>f</sub>,n] denotes $\langle c_{i,n} f^{\dagger}_{j,n} \rangle $.

5.  The last step is to get the output in a form directly pasteable into ALF. For this we use the function `alfForm`, which takes two arguments, `ifRetain` and `SUN`, and both have default values of "no". 
    1. We always assume that the Gren function is diagonal in the flavour/colour index. If we pass <kbd>SUN->"yes"</kbd> in alfForm, all color indices are set to 1, imposing $SU_N$ symmetry.
    2. passing <kbd> ifRetain -> "yes"</kbd>  tells alfForm to preserve the fermion symbol in the indices, perhaps useful if you are working with bilayer or Kondo systems. 
    3. Examples: 
        - <kbd>alfFrom[GR[i<sub>c</sub>,j<sub>f</sub>,n], ifRetain->"no",  SUN->"no"] </kbd> = GR(i,j,n)
        - <kbd>alfFrom[GR[i<sub>c</sub>,j<sub>f</sub>,n], ifRetain->"yes", SUN->"no"] </kbd> = GR(ic,jf,n)
        - <kbd>alfFrom[GR[i<sub>c</sub>,j<sub>f</sub>,n], ifRetain->"yes", SUN->"yes"] </kbd> = GR(ic,jf,1)
## dimer correlations
![dimer correlation](demo_files/dd.png){width=50%}
