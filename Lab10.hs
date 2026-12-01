{-# OPTIONS_GHC -Wincomplete-patterns #-}

-- CS 131 - Lab 10: Programs as Proofs, a Short Haskell Warmup
--
-- Replace each typed hole (_) with a Haskell expression of the stated type.
-- Don't change the type signatures or the type definitions.
-- Don't use undefined, error, or recursion to fill a hole.
--
-- While there are still holes, load the file with:
--   ghci -fdefer-typed-holes Lab10.hs
-- GHC then reports the type each hole needs and what's in scope there.
--
-- When you're done, check the whole file with:
--   ghc -fno-code -fno-defer-typed-holes -Werror=incomplete-patterns Lab10.hs
-- It must finish with no errors.

module Lab10 where

--------------------------------------------------------------------------------
-- The logic toolkit: PROVIDED, DO NOT CHANGE
--------------------------------------------------------------------------------

-- p AND q: evidence for both.
data And p q = And p q deriving (Eq, Show)

-- p OR q: evidence for one side, tagged with which side it is.
data Or p q = OrL p | OrR q deriving (Eq, Show)

-- Falsehood: no constructors, so a total program can't make one from nothing.
data F

-- NOT p: a function that turns evidence for p into a contradiction.
type Not p = p -> F

--------------------------------------------------------------------------------
-- Worked example: PROVIDED
--------------------------------------------------------------------------------

wrapLeft :: p -> Or p q
wrapLeft p = OrL p

--------------------------------------------------------------------------------
-- Exercise 1: Make a conjunction
--------------------------------------------------------------------------------

makeBoth :: p -> q -> And p q
makeBoth p q = _

--------------------------------------------------------------------------------
-- Exercise 2: Use a function, then remember what you started with
--------------------------------------------------------------------------------

applyAndRemember :: (p -> q) -> p -> And p q
applyAndRemember pToQ p = _

--------------------------------------------------------------------------------
-- Exercise 3: Handle either possibility (keep both equations!)
--------------------------------------------------------------------------------

sameEither :: Or p p -> p
sameEither (OrL p) = _
sameEither (OrR p) = _

--------------------------------------------------------------------------------
-- Exercise 4: Negation is a function
--------------------------------------------------------------------------------

reachFalse :: p -> Not p -> F
reachFalse p notP = _

--------------------------------------------------------------------------------
-- Optional stretch: eliminating a general disjunction
-- Uncomment these lines only when you're ready to complete them.
--------------------------------------------------------------------------------

-- caseSplit :: (p -> r) -> (q -> r) -> Or p q -> r
-- caseSplit fromP fromQ choice = _
