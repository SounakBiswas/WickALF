# WickALF:  correlation functions for use with the ALF library

This is a basic Wick contractor for use with the ALF library, I hope this is going to be less error prone and less convenient. The answers are directly in
a form pasteable to ALF.

## tl;dr version
![spin correlation](demo_files/tldr.png){width=70%}

## How to

1. The package is called WickALF.wl which must first be included as follows

    ```
    PrependTo[$Path, "/location/to/folder/"];
    << WickALF` 
    ```

2. Tell WickALF that a particular symbol is a fermion as opposed to a scalar symbol 

   `addFermion[c] `

   One can add multiple fermion symbols, perhaps to signify spins and electrons, or just electrons on different layers.

3. Construct whatever operators you may want to use. For this one must form products and sums of fermion operators. 
     1. Fermions are specified using two subscripts as $c_{i,\alpha}$. Subscripts can be directly typed by the standard `ctr`+`_`.
   The index $i$ is intended to denote the orbital (physical site or momentum, say) while $\alpha$ would index either the flavour or the $SU(N)$ colour.
      Optionally Fermion opertors can carry a time index, specified, like other functional dependences in Mathematica, with a square bracket.
     2. Hermitian conjugates are specified by the Mathematica function `SuperDagger`. `SuperDagger[c]` automatically displays as $c^{\dagger}$. In Mathematica,
you can also directly input this by going to the superscript (`ctr`+`^`) and typing the dagger (`esc`, `dg` and `esc` in sequence) to the same effect. Or you could torture yourself by typing out `SuperDagger[c]` or (after loading WickALF) `Dag[c]`.
     3.  $`{c^{\dagger}}_{i,\alpha}[t]`$, ${(c_{i,\alpha})}^{\dagger}[t]$ and $(c_{i,\alpha}[t])^{\dagger}$ are all exactly equivalent. Feel free to input whichever form you like.
     4.  Operator products are denoted by  `CenterDot`, to distinguish by scalar products. `CenterDot[A,B]` displays as $A \cdot B$. Fortunately, `CenterDot`, is an infix operator in Mathematica, like `Plus` or `Times`, allowing us to directly type in the CenterDot by typing  `esc`,`.` and  `esc` in sequence. So just type  `A` `esc` `.` `esc` `B` to get $A \cdot B$, and you can conveniently construct any operators you like.

4.   Finally, send the operator you formed into `WickD` which carries out the Wick decomposition. Two important things to note here :
     1. All fermions should carry a time index or none should. If there aren't any time indices the answer is calculated in terms of `GR` and `GRC` matrices usually employed in ALF.
     2. If fermions have time indices, they should have only two time indices, `T` and `0`, as the answer is calculated in terms of the ALF matrices `GTT`, `GT0`, `G0T` and `G00`. Additionally answers could involve kronecker delta functions `KroneckerDelta(i,j)` the definition of which I expect the user to provide. Didn't want to make it ugly by including if-then-else cases here.
     3. Both kinds of green functions in the results of `WickD` are displayed with three arguments: the first two denote the fermion, and the last denote the flavour/ color. For example the green function function $` \langle c_{i,n} {f^{\dagger}}_{j,n} \rangle `$ will be displayed in the output of `WickD` as <code>GR[i<sub>c</sub>,j<sub>f</sub>,n]</code> .

5.  The last step is to get the output in a form directly pasteable into ALF. For this we use the function `alfForm`, which takes two arguments, `ifRetain` and `SUN`, and both have default values of "no". Please only pass outputs from the `WickD` into `alfForm`. It doesn't work with user input. 
    1. We always assume that the Gren function is diagonal in the flavour/colour index. If we pass `SUN->"yes"` in alfForm, all colour indices are set to 1, imposing $SU_N$ symmetry.
    2. passing ` ifRetain -> "yes"`  tells `alfForm` to preserve the fermion symbol in the indices, perhaps useful if you are working with bilayer or Kondo systems. If using one kind of fermion symbol, it is better set to "no" (default), setting things like  <code>GR[i<sub>c</sub>,j<sub>c</sub>,n]</code> to `GR(i,j,n)` instead of the redundant `GR(ic,jc,1)`.
    3. Examples: 
        - <code>alfForm[GR[i<sub>c</sub>,j<sub>f</sub>,n], ifRetain->"no",  SUN->"no"] </code> =  `GR(i,j,n)`
        - <code>alfForm[GR[i<sub>c</sub>,j<sub>f</sub>,n], ifRetain->"yes", SUN->"no"] </code> =  `GR(ic,jf,n)`
        - <code>alfForm[GR[i<sub>c</sub>,j<sub>f</sub>,n], ifRetain->"yes", SUN->"yes"]</code>  = `GR(ic,jf,1)`
## Demonstration of dimer-correlation calculation
![dimer correlation](demo_files/dd.png){width=70%}
