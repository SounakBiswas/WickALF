## Wick ALF: a basic wick contractor for wick decomposition of observables.

This is a basic Wick contractor for use with the ALF library, I hope this is going to be less error prone and less convenient.

## tl;dr version
![spin correlation](demo_files/tldr.png)

##Detailed intro

1. The package is called WickALF.wl which must first be included as follows
   ` ``PrependTo[$Path, "/home/sounak/Codes2/WickALF"];
<< WickALF`` `

2. Tell WickALF that a particular symbol is a fermion as opposed to a scalar symbol 

` addFermion[c] `

3.
