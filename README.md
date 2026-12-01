# CS 131 Lab 10: Programs as Proofs

Starter code for Lab 10. The full instructions are on the course site: <https://www.cs.hmc.edu/~bang/cs131/labs/lab10/>.

## Files

- `Lab10.hs`: the `And`, `Or`, `Not`, and `F` types, one worked example, and four short functions with typed holes (`_`)
  for you to fill in. An optional stretch function is commented out at the bottom.

## Getting started (on cs131.cs.hmc.edu)

```bash
cd cs131
git clone https://github.com/hmc-cs-131-fa-2026/curry-howard-lab.git
cd curry-howard-lab
ghci -fdefer-typed-holes Lab10.hs
```

After you edit `Lab10.hs`, use `:reload` (or `:r`) in GHCi to pick up your changes.

## Checking your work

```bash
ghc -fno-code -fno-defer-typed-holes -Werror=incomplete-patterns Lab10.hs
```

This should finish with no errors.

## Submitting

Upload your `Lab10.hs` to the **Lab 10** assignment on Gradescope. Credit is for completion, not correctness.
