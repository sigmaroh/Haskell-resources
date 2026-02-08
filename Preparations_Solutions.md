# Haskell Programming Paradigms - Solutions

This document contains solutions to all preparation problems from Sessions 2-13.

---

## Session 2: First steps

### Question 1
Load the program simple.hs available from the Moodle section about this session. Try to evaluate laengde myList. What do you think the result of sumtree myBigOak will be? Try to explain why, Then check your answer by asking Haskell.

**Note:** This is an exploratory exercise that requires loading the provided file. The solution depends on the contents of `simple.hs`.

### Question 2
Define a function `second` that will, when given a list, return the second element of the list if it exists. As examples of what this function should do, we expect that `second [1,4,5,6]` will give us 4, and that `second ["some", "bizarre", "mango"]` will give us "bizarre".

**Solution:**
```haskell
second :: [a] -> a
second (_:x:_) = x
second _ = error "List has less than 2 elements"

-- Alternative using Maybe for safety
second :: [a] -> Maybe a
second (_:x:_) = Just x
second _ = Nothing
```

**Testing:**
```haskell
second [1,4,5,6]        -- 4
second ["some", "bizarre", "mango"]  -- "bizarre"
second [1]             -- error or Nothing
second []              -- error or Nothing
```

**Note:** The function is not total when using the first definition (it will error on lists with less than 2 elements). The Maybe version is total.

---

## Session 3: Types and classes

### Question 1
Write down Haskell definitions of `quango` and `tango` that have the following types; it is not important what the definitions do as long as they are type correct.
- `quango :: a -> [a]`
- `tango :: Num p1 => (a, b) -> p2 -> p1`

Are `quango` and `tango` polymorphic? If so, tell us if for each of them if this involves parametric polymorphism or overloading (ad hoc polymorphism) or maybe both – and how. If not, tell us why.

**Solution:**
```haskell
quango :: a -> [a]
quango x = [x]

tango :: Num p1 => (a, b) -> p2 -> p1
tango _ _ = 0
```

**Polymorphism Analysis:**
- `quango` uses **parametric polymorphism** - it works for any type `a` without constraints.
- `tango` uses **both parametric and ad hoc polymorphism**:
  - Parametric: `a` and `b` are type parameters
  - Ad hoc (overloading): `p1` must be an instance of `Num` type class

### Question 2
Find a terminating reduction sequence of the λ-expression `(λx.xy)(λz.(λu.uu))`

**Solution:**
This is a λ-calculus reduction problem:
```
(λx.xy)(λz.(λu.uu))
→β (λz.(λu.uu))y
→β (λu.uu)
```

The expression reduces to `(λu.uu)`, which is the identity function that applies its argument to itself.

---

## Session 4: Defining functions; List comprehension

### Question 1
Define, using pattern matching and without using the length function, a function `onlytwo` that tells us if a list has precisely two elements – in which case it must return True – or not, in which case it must return False. What is the type of `onlytwo`?

**Solution:**
```haskell
onlytwo :: [a] -> Bool
onlytwo (_:_:[]) = True
onlytwo _ = False
```

**Type:** `onlytwo :: [a] -> Bool`

**Testing:**
```haskell
onlytwo [1,2]     -- True
onlytwo [1,2,3]   -- False
onlytwo [1]       -- False
onlytwo []        -- False
```

### Question 2
The dot product of two pairs of numbers (a, b) and (c, d) is the number a · c + b · d. Define, using list comprehension, a function `alldots` that takes two lists of pairs of numbers and returns all the possible dot products of every pair from the first list and every pair from the second list. Find two good test cases for testing your function definition and use them to test your code. What is the type of `alldots`?

**Solution:**
```haskell
alldots :: Num a => [(a, a)] -> [(a, a)] -> [a]
alldots xs ys = [fst x * fst y + snd x * snd y | x <- xs, y <- ys]
```

**Type:** `alldots :: Num a => [(a, a)] -> [(a, a)] -> [a]`

**Testing:**
```haskell
-- Test case 1
alldots [(1,2), (3,4)] [(5,6), (7,8)]
-- Results: [1*5+2*6, 1*7+2*8, 3*5+4*6, 3*7+4*8]
-- = [17, 23, 39, 53]

-- Test case 2
alldots [(0,1)] [(2,3), (4,5)]
-- Results: [0*2+1*3, 0*4+1*5]
-- = [3, 5]
```

---

## Session 5: Recursion

### Question 1
Define the function `replicate` using recursion – and use pattern matching in your solution. This function takes an integer n and an element x and gives us a list with n elements where x has been repeated exactly n times. As an example, `replicate 3 5` should give us `[5,5,5]`. What should the type of `replicate` be?

**Solution:**
```haskell
replicate :: Int -> a -> [a]
replicate 0 _ = []
replicate n x = x : replicate (n-1) x
```

**Type:** `replicate :: Int -> a -> [a]`

**Testing:**
```haskell
replicate 3 5        -- [5,5,5]
replicate 0 'a'      -- []
replicate 4 "hi"    -- ["hi","hi","hi","hi"]
```

### Question 2
Define the function `improve` using recursion – and use pattern matching in your solution. It takes a list xs and, if xs contains at least two elements, it gives us a list where every other element has been removed. As an example, `improve [1,2,3,4,5,6,7]` should give us `[1,3,5,7]`. What should the type of `improve` be?

**Solution:**
```haskell
improve :: [a] -> [a]
improve [] = []
improve [x] = [x]
improve (x:_:xs) = x : improve xs
```

**Type:** `improve :: [a] -> [a]`

**Testing:**
```haskell
improve [1,2,3,4,5,6,7]  -- [1,3,5,7]
improve [1,2,3,4]         -- [1,3]
improve [1]               -- [1]
improve []                -- []
```

---

## Session 6: Higher-order functions

### Question 1
Every letter in the lowercase English alphabet has a position. "a" has position 1, "c" has position 3 and "h" has position 8. In Haskell, every string is a list of characters. So String is the same type as [Char]. We can define a function `positions` that, given a string of lowercase letters str gives us the list of positions of the characters in str. As an example, `positions "abba"` gives us `[1,2,2,1]`. Use the higher-order functions in Chapter 7 to define `positions`. Here it useful to remember that the ordinal value of a character can be computed using the function `fromEnum` found in the prelude. We have that `fromEnum 'a'` is 97 and that `fromEnum 'b'` is 98.

**Solution:**
```haskell
positions :: String -> [Int]
positions str = map (\c -> fromEnum c - fromEnum 'a' + 1) str
```

**Alternative using function composition:**
```haskell
positions :: String -> [Int]
positions = map (\c -> fromEnum c - 96)  -- 96 = fromEnum 'a' - 1
```

**Testing:**
```haskell
positions "abba"  -- [1,2,2,1]
positions "c"     -- [3]
positions "h"     -- [8]
```

### Question 2
The function `sumsq` takes an integer n as its argument and returns the sum of the squares of the first n integers. So `sumsq n` returns the sum 1² + 2² + ... + n². As an example, `sumsq 4` gives us 30 and `sumsq 9` gives us 285. Use `foldr` to define `sumsq` – and do not use `map`.

**Solution:**
```haskell
sumsq :: Int -> Int
sumsq n = foldr (\x acc -> x*x + acc) 0 [1..n]
```

**Type:** `sumsq :: Int -> Int`

**Testing:**
```haskell
sumsq 4  -- 1² + 2² + 3² + 4² = 1 + 4 + 9 + 16 = 30
sumsq 9  -- 285
sumsq 0  -- 0
```

---

## Session 7: Declaring types and type classes

### Question 1
Unary numerals consist of a finite sequence of I's followed by a Z. The natural number n can be represented as n successive I's and a Z, so e.g. 4 is represented in unary notation as IIIIZ. The natural number 0 is represented as Z. Define a recursive datatype `Unary` for unary numerals and use your type definition to define a function `unary2int` of type `unary2int :: Unary -> Integer` that finds the natural number represented by a given number. As an example, `unary2int IIIIZ` should give us 4.

**Solution:**
```haskell
data Unary = Z | I Unary deriving Show

unary2int :: Unary -> Integer
unary2int Z = 0
unary2int (I u) = 1 + unary2int u
```

**Testing:**
```haskell
-- Representing 4 as IIIIZ
let four = I (I (I (I Z)))
unary2int four  -- 4

-- Representing 0 as Z
unary2int Z     -- 0

-- Representing 1 as IZ
unary2int (I Z) -- 1
```

### Question 2
Use the declaration of the type `Tree` on page 97 to define a function `least` that finds the least element in a given binary tree. What should the type of `least` be?

**Solution:**
Assuming the Tree type from the book:
```haskell
data Tree a = Leaf a | Node (Tree a) a (Tree a)

least :: Ord a => Tree a -> a
least (Leaf x) = x
least (Node left x right) = minimum [least left, x, least right]
```

**Type:** `least :: Ord a => Tree a -> a`

**Alternative using pattern matching more explicitly:**
```haskell
least :: Ord a => Tree a -> a
least (Leaf x) = x
least (Node left x right) = min x (min (least left) (least right))
```

---

## Session 8: Catching up

No specific preparation problems provided for this session.

---

## Session 9: Interactive programming

### Question 1
Write a Haskell program that asks for the name of the user and greets the user with a "Hello". We would like to see the following behaviour:
```
*Main> hello
What is your name?
Graham
Hello Graham
*Main>
```

**Solution:**
```haskell
hello :: IO ()
hello = do
  putStrLn "What is your name?"
  name <- getLine
  putStrLn ("Hello " ++ name)
```

### Question 2
Find out what the following expression does:
```haskell
sequence [putStr "rip", putStr "rap", return ()]
```
and why Haskell will complain about
```haskell
sequence [putStr "rip", putStr "rap", getChar]
```
Then give an explanation.

**Solution:**

The first expression:
```haskell
sequence [putStr "rip", putStr "rap", return ()]
```
This works because all elements are of type `IO ()`. The `sequence` function executes all IO actions in order and collects their results. Since all are `IO ()`, it returns `IO [()]`, which when executed will print "riprap" and return `[(), (), ()]`.

The second expression:
```haskell
sequence [putStr "rip", putStr "rap", getChar]
```
Haskell will complain because the types don't match:
- `putStr "rip" :: IO ()`
- `putStr "rap" :: IO ()`
- `getChar :: IO Char`

All elements in a list must have the same type for `sequence` to work. The first two are `IO ()` but `getChar` is `IO Char`, so they can't be in the same list.

---

## Session 10: Functors

### Question 1
An onion consists of a finite number of layers surrounding a core. In this problem, we let the core be a value. Below is a declaration of an algebraic datatype `Onion a` parameterized by the type `a`:
```haskell
data Onion a = Core a | Layer (Onion a)
```
Define `Onion` as an instance of `Functor`. Hint: Be inspired by how the book shows how one can let the Tree type become an instance of Functor.

**Solution:**
```haskell
instance Functor Onion where
  fmap f (Core x) = Core (f x)
  fmap f (Layer o) = Layer (fmap f o)
```

**Explanation:** The `fmap` function applies the function `f` to the core value when we have a `Core`, and recursively applies `fmap` to the inner onion when we have a `Layer`.

**Testing:**
```haskell
let onion = Layer (Layer (Core 5))
fmap (*2) onion  -- Layer (Layer (Core 10))
```

### Question 2
Check that the first two applicative laws at the top of page 163 hold for the `Maybe` type. Hint: Use the definitions of `pure` and `<*>` on page 160.

**Solution:**

The first two applicative laws are:
1. **Identity law:** `pure id <*> v = v`
2. **Composition law:** `pure (.) <*> u <*> v <*> w = u <*> (v <*> w)`

For `Maybe`:
- `pure x = Just x`
- `Nothing <*> _ = Nothing`
- `Just f <*> Nothing = Nothing`
- `Just f <*> Just x = Just (f x)`

**Checking Identity Law:**
```haskell
pure id <*> Nothing = Just id <*> Nothing = Nothing  ✓
pure id <*> Just x = Just id <*> Just x = Just (id x) = Just x  ✓
```

**Checking Composition Law:**
We need to show: `pure (.) <*> u <*> v <*> w = u <*> (v <*> w)`

Case analysis:
- If any of `u`, `v`, or `w` is `Nothing`, both sides equal `Nothing` ✓
- If all are `Just`:
  - Left: `Just (.) <*> Just f <*> Just g <*> Just x = Just ((.) f g) <*> Just x = Just ((f . g) x) = Just (f (g x))`
  - Right: `Just f <*> (Just g <*> Just x) = Just f <*> Just (g x) = Just (f (g x))` ✓

---

## Session 11: Monads

### Question 1
Define a function
```haskell
tuple :: Monad m => m a -> m b -> m (a, b)
```
using explicit `(>>=)` and then again, now using do-notation. What does the function do in the case, where the monad is `Maybe`?

**Solution:**

**Using explicit `(>>=)`:**
```haskell
tuple :: Monad m => m a -> m b -> m (a, b)
tuple ma mb = ma >>= \a -> mb >>= \b -> return (a, b)
```

**Using do-notation:**
```haskell
tuple :: Monad m => m a -> m b -> m (a, b)
tuple ma mb = do
  a <- ma
  b <- mb
  return (a, b)
```

**For `Maybe` monad:**
- `tuple (Just 1) (Just 2) = Just (1, 2)`
- `tuple Nothing (Just 2) = Nothing`
- `tuple (Just 1) Nothing = Nothing`
- `tuple Nothing Nothing = Nothing`

The function combines two `Maybe` values into a `Maybe` pair. If either is `Nothing`, the result is `Nothing`; otherwise, it's `Just (a, b)`.

### Question 2
What is the expression (that uses `(>>=)`) that is equivalent to the following do block?
```haskell
do y <- z
   s y
   return (f y)
```

**Solution:**
```haskell
z >>= \y -> s y >>= \_ -> return (f y)
```

Or more simply, since `s y` likely returns `IO ()` or similar and we ignore its result:
```haskell
z >>= \y -> s y >> return (f y)
```

**Explanation:** 
- `y <- z` becomes `z >>= \y -> ...`
- `s y` (which is executed for its effect) becomes `s y >>= \_ -> ...` or `s y >> ...`
- `return (f y)` stays as `return (f y)`

---

## Session 12: Catching up again

### Question 1
Earlier in the course, we saw how one can declare an algebraic datatype for onions. Here it is again:
```haskell
data Onion a = Core a | Layer (Onion a) deriving Show
```
We saw how to define `Onion` to be a functor. Now define it to be an applicative functor and a monad.

**Solution:**

**Applicative Functor:**
```haskell
instance Applicative Onion where
  pure = Core
  Core f <*> Core x = Core (f x)
  Core f <*> Layer o = Layer (fmap f o)
  Layer o <*> x = Layer (o <*> x)
```

**Monad:**
```haskell
instance Monad Onion where
  return = Core
  Core x >>= f = f x
  Layer o >>= f = Layer (o >>= f)
```

**Explanation:**
- For `Applicative`: `pure` wraps a value in `Core`. The `<*>` operator applies a function wrapped in an onion to a value wrapped in an onion.
- For `Monad`: `return` wraps a value in `Core`. The `>>=` operator (bind) applies a function to the core value when we have a `Core`, and recursively processes layers.

### Question 2
What does this piece of code do? Which monad is involved? Explain!
```haskell
plop f [] = return []
plop f (x:xs) = do
  y <- f x
  ys <- plop f xs
  return (y:ys)
```

**Solution:**

This function is `mapM` (or `traverse`). It applies a monadic function `f :: a -> m b` to each element of a list and collects the results.

**The monad involved:** The monad `m` that `f` returns values in (could be `Maybe`, `IO`, `[]`, `State`, etc.).

**What it does:**
- Base case: `plop f [] = return []` - returns an empty list wrapped in the monad
- Recursive case: Applies `f` to the head `x`, gets `y` from the monad, recursively processes the tail to get `ys`, then returns `y:ys` wrapped in the monad

**Example with `Maybe`:**
```haskell
plop (\x -> if x > 0 then Just (x*2) else Nothing) [1,2,3]
-- Just [2,4,6]

plop (\x -> if x > 0 then Just (x*2) else Nothing) [1,-2,3]
-- Nothing (because f (-2) = Nothing)
```

**Example with List monad:**
```haskell
plop (\x -> [x, x+1]) [1,2]
-- [[1,2], [1,3], [2,2], [2,3]]
```

---

## Session 13: Lazy evaluation

### Question 1
Give two different definitions (one using recursion, one not using recursion) of a function `nsonly` that takes as input a number n and gives us the infinite list consisting of 0ⁿ, 1ⁿ, 2ⁿ, 3ⁿ, ...

**Solution:**

**Using recursion:**
```haskell
nsonly :: Int -> [Int]
nsonly n = nsonly' n 0
  where
    nsonly' n m = (m^n) : nsonly' n (m+1)
```

**Without recursion (using list comprehension or higher-order functions):**
```haskell
nsonly :: Int -> [Int]
nsonly n = [x^n | x <- [0..]]
```

**Or using map:**
```haskell
nsonly :: Int -> [Int]
nsonly n = map (^n) [0..]
```

**Testing (taking first few elements):**
```haskell
take 5 (nsonly 2)  -- [0, 1, 4, 9, 16] (squares)
take 5 (nsonly 3)  -- [0, 1, 8, 27, 64] (cubes)
```

### Question 2
Here is a definition of an expression:
```haskell
plip = fst (17, f 484000)
  where f x = f x + 1
```
What is the value of `plip`? Explain!

**Solution:**

The value of `plip` is `17`.

**Explanation:**
- `fst` extracts the first element of a pair
- The pair is `(17, f 484000)`
- Due to **lazy evaluation**, Haskell doesn't evaluate `f 484000` until it's needed
- Since `fst` only needs the first element, `f 484000` is never evaluated
- `f 484000` would be an infinite computation (`f x = f x + 1` recurses forever), but because of lazy evaluation, we never attempt to compute it
- Therefore, `plip = 17`

This demonstrates how lazy evaluation allows us to work with potentially infinite computations as long as we don't force their evaluation.

---

## Summary

All solutions have been provided for the preparation problems from Sessions 2-13. The solutions follow Haskell best practices and demonstrate:
- Pattern matching
- Recursion
- Higher-order functions
- Type classes (Functor, Applicative, Monad)
- Lazy evaluation
- IO programming

