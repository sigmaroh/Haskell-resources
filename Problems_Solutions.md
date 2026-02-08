# Haskell Programming Paradigms - Problems Solutions

This document contains solutions to all problems from Sessions 2-13.

---

## Session 2: First steps in Haskell

### Problem 1
Use the functions in Section 2.4 to define a function `allbutsecond` that will, when given a list, return the list consisting of all but the second element of the list.

**Solution:**
```haskell
allbutsecond :: [a] -> [a]
allbutsecond [] = []
allbutsecond [x] = [x]
allbutsecond (x:y:xs) = x : xs
```

**Testing:**
```haskell
allbutsecond [1,4,5,6]              -- [1,5,6]
allbutsecond ["some","bizarre","mango"]  -- ["some","mango"]
```

### Problem 2
Use the functions in Section 2.3 to define a function `midtover` that will, when given a list of length n, return a pair of two lists such that the first list consists of the first ⌊n/2⌋ elements and the second list consists of the remaining elements.

**Solution:**
```haskell
midtover :: [a] -> ([a], [a])
midtover xs = (take (length xs `div` 2) xs, drop (length xs `div` 2) xs)
```

**Testing:**
```haskell
midtover [1,4,5,6]  -- ([1,4],[5,6])
midtover ["this","is","actually","a","fairly","long","list"]
-- (["this","is","actually"],["a","fairly","long","list"])
```

### Problem 3
Something is wrong in the following code. What is wrong? Explain. Then repair the code.
```haskell
N = a 'div' length xs
where
  a = 10
  xs = [1,2,3,4,5]
```

**Solution:**
The problem is that `N` starts with an uppercase letter, which in Haskell is reserved for type constructors and type variables. Variable names must start with lowercase letters.

**Fixed code:**
```haskell
n = a `div` length xs
where
  a = 10
  xs = [1,2,3,4,5]
```

### Additional Problems

**a) Using reverse to define last:**
```haskell
last :: [a] -> a
last = head . reverse
```

**b) Modify qsort for descending order:**
```haskell
qsort :: Ord a => [a] -> [a]
qsort [] = []
qsort (x:xs) = qsort larger ++ [x] ++ qsort smaller
  where
    larger = [a | a <- xs, a >= x]
    smaller = [a | a <- xs, a < x]
```

The function call `qsort ["kpst","ding","bop","plip"]` makes sense because strings are instances of `Ord`, so they can be compared.

**c) Replacing <= with < in qsort:**
If we replace `<=` with `<`, elements equal to the pivot will be excluded from both sublists, causing them to be lost. The function will not preserve all elements.

---

## Session 3: Types and type classes

### Problem 1
What is the type of the function `twice f x = f (f x)`?

**Solution:**
```haskell
twice :: (a -> a) -> a -> a
```

The function is **parametrically polymorphic** - it works for any type `a`.

For `twicetwo (f, x) = f (f x)`:
```haskell
twicetwo :: (a -> a, a) -> a
```

### Problem 2
Here is a term in the λ-calculus: `(λx.xx)(λx.xx)`. Are the bound variables distinct?

**Solution:**
No, they are not distinct. We can rename them: `(λx.xx)(λy.yy)`

This term has no normal form - it reduces to itself: `(λx.xx)(λx.xx) →β (λx.xx)(λx.xx)`

### Problem 3
What is the type of `dingo (x, y) = [x, y]`?

**Solution:**
```haskell
dingo :: (a, a) -> [a]
```

The function is **parametrically polymorphic**.

### Problem 4
Why are function types not allowed to be members of the type class `Eq`?

**Solution:**
Function equality is undecidable in general (this relates to the halting problem). We cannot determine if two functions are equal for all possible inputs.

### Additional Problems

**a) Type of `mango 14`:**
```haskell
mango :: Num a => a -> a -> a -> a
mango 14 :: Num a => a -> a -> a
```

**b) Function `bingo`:**
```haskell
bingo :: a -> a
bingo x = x
```
This uses **parametric polymorphism**.

**c) Function `thesame`:**
```haskell
thesame :: Eq a => [(a, a)] -> [(a, a)]
thesame = filter (\(x, y) -> x == y)
```

**d) Type of `[(+), (*), (+), (-)]`:**
```haskell
[(+), (*), (+), (-)] :: Num a => [a -> a -> a]
```

The expression `[(+), (*), (+), (-), (++)]` has no valid type because `(++)` has type `[a] -> [a] -> [a]`, which doesn't match `Num a => a -> a -> a`.

**e) Type of `map`:**
```haskell
map :: (a -> b) -> [a] -> [b]
```

**f) Expression with type `(Ord a1, Eq a2) => a2 -> a2 -> (a1, a1) -> a1`:**
```haskell
\a b (x, y) -> if a == b then min x y else max x y
```

**g) Curried version of `madras`:**
```haskell
madras :: (t -> t -> t) -> t -> t -> t
madras f x y = f (f x x) y
```

---

## Session 4: Functions and lists

### Problem 1
Define a function `idhead` that tells us if a list of pairs begins with a pair whose first and second components are identical.

**Solution:**
```haskell
idhead :: Eq a => [(a, a)] -> Bool
idhead [] = False
idhead ((x, y):_) = x == y
```

**Type:** `idhead :: Eq a => [(a, a)] -> Bool` - uses **ad hoc polymorphism** (requires `Eq` constraint).

### Problem 2
Use list comprehension to define a function `pyt` that, when given an integer k, gives us a list of all Pythagorean triples whose largest element is at most k.

**Solution:**
```haskell
pyt :: Int -> [(Int, Int, Int)]
pyt k = [(a, b, c) | c <- [1..k], b <- [1..c], a <- [1..b], 
                     a^2 + b^2 == c^2, a <= b, b < c]
```

**Type:** `pyt :: Int -> [(Int, Int, Int)]`

### Problem 3
Define a function `bighead` that tells us how many elements in a list xs are greater than the head of xs.

**Solution:**
```haskell
bighead :: Ord a => [a] -> Int
bighead [] = 0
bighead (x:xs) = length [y | y <- xs, y > x]
```

**Type:** `bighead :: Ord a => [a] -> Int`

### Problem 4
Show how the meaning of `plonk x y z = x+y+z` can be given in terms of lambda expressions.

**Solution:**
```haskell
plonk = \x -> \y -> \z -> x + y + z
-- or
plonk = \x y z -> x + y + z
```

**Type:** `plonk :: Num a => a -> a -> a -> a`

### Problem 5
Use list comprehension to define a function `isperfect` that tells us if a given natural number is a perfect number.

**Solution:**
```haskell
isperfect :: Int -> Bool
isperfect n = n == sum [d | d <- [1..n-1], n `mod` d == 0]
```

**Type:** `isperfect :: Int -> Bool`

### Additional Problems

**a) Function `sevens`:**
```haskell
sevens :: Int -> [Int]
sevens k = [n | n <- [1..k-1], n `mod` 7 == 0]
```

**b) Function `flop`:**
```haskell
flop :: [(a, b)] -> [(b, a)]
flop = map (\(x, y) -> (y, x))
```

**c) Function `dupli`:**
```haskell
dupli :: [a] -> [a]
dupli = concat . map (\x -> [x, x])
```

**d) Alternative definition of `sums`:**
```haskell
sums :: Int -> Int -> [Int]
sums m n = concat [[x+y | y <- [1..n]] | x <- [1..m]]
```

---

## Session 5: Recursion

### Problem 1
Define your own version of `reverse`, called `rev`.

**Solution:**
```haskell
rev :: [a] -> [a]
rev [] = []
rev (x:xs) = rev xs ++ [x]
```

**Type:** `rev :: [a] -> [a]`

### Problem 2
Write a function `descending` that returns `True` if a list is descending and `False` otherwise.

**Solution:**
```haskell
descending :: Ord a => [a] -> Bool
descending [] = True
descending [x] = True
descending (x:y:xs) = x >= y && descending (y:xs)
```

**Type:** `descending :: Ord a => [a] -> Bool`

### Problem 3
Define the function `isolate` that takes a list and an element and returns a pair of lists: one with all elements not equal to x, and one with all occurrences of x.

**Solution:**
```haskell
isolate :: Eq a => [a] -> a -> ([a], [a])
isolate [] _ = ([], [])
isolate (y:ys) x
  | y == x    = let (notx, isx) = isolate ys x in (notx, y:isx)
  | otherwise = let (notx, isx) = isolate ys x in (y:notx, isx)
```

**Type:** `isolate :: Eq a => [a] -> a -> ([a], [a])`

### Problem 4
Define the function `wrapup` that takes a list and returns a list of lists, where each list contains successive identical elements.

**Solution:**
```haskell
wrapup :: Eq a => [a] -> [[a]]
wrapup [] = []
wrapup (x:xs) = 
  let (same, rest) = isolate (x:xs) x
  in (x:same) : wrapup rest
  where
    isolate [] _ = ([], [])
    isolate (y:ys) z
      | y == z    = let (notz, isz) = isolate ys z in (notz, y:isz)
      | otherwise = let (notz, isz) = isolate ys z in (y:notz, isz)
```

**Better solution using helper:**
```haskell
wrapup :: Eq a => [a] -> [[a]]
wrapup [] = []
wrapup (x:xs) = (x:same) : wrapup rest
  where
    (same, rest) = span (== x) (x:xs)
```

### Problem 5
Fix the `triples` function that converts a list of 3-tuples into a tuple of 3 lists.

**Solution:**
```haskell
triples :: [(a, a, a)] -> ([a], [a], [a])
triples [] = ([], [], [])
triples ((a, b, c):xs) = 
  let (as, bs, cs) = triples xs
  in (a:as, b:bs, c:cs)
```

**Type:** `triples :: [(a, a, a)] -> ([a], [a], [a])`

### Additional Problems

**a) Function `rle` (run-length encoding):**
```haskell
rle :: Eq a => [a] -> [(a, Int)]
rle [] = []
rle (x:xs) = 
  let (same, rest) = span (== x) (x:xs)
  in (x, length same) : rle rest
```

**b) Function `amy`:**
```haskell
amy :: (a -> Bool) -> [a] -> Bool
amy _ [] = False
amy p (x:xs) = p x || amy p xs
```

**c) Function `frequencies`:**
```haskell
frequencies :: String -> [(Char, Int)]
frequencies [] = []
frequencies (x:xs) = 
  let count = length (filter (== x) (x:xs))
      rest = filter (/= x) xs
  in (x, count) : frequencies rest
```

**d) Function `cfrac`:**
```haskell
cfrac :: Fractional a => a -> Int -> [Int]
cfrac r 0 = []
cfrac r n = 
  let a0 = floor r
      r' = 1 / (r - fromIntegral a0)
  in a0 : cfrac r' (n-1)
```

---

## Session 6: Higher-order functions

### Problem 1
Define a function `dbs` that takes a list of pairs of numbers and returns the list of tuples in which the second element is two times the first element.

**Solution:**
```haskell
dbs :: [(Int, Int)] -> [(Int, Int)]
dbs = filter (\(x, y) -> y == 2 * x)
```

### Problem 2
Define the function `within` that takes a list of numbers and a pair, and returns numbers within the range (inclusive).

**Solution:**
```haskell
within :: [Int] -> (Int, Int) -> [Int]
within xs (n1, n2) = filter (\x -> x >= min n1 n2 && x <= max n1 n2) xs
```

### Problem 3
Implement the function `sumrows` that takes a list of number lists and returns a list where each number is the sum of the corresponding row.

**Solution:**
```haskell
sumrows :: [[Int]] -> [Int]
sumrows = map sum
```

### Problem 4
Define the function `approx` that approximates e using the first n terms of the infinite series.

**Solution:**
```haskell
fact :: Int -> Int
fact k = product [1..k]

approx :: Int -> Double
approx n = sum [1.0 / fromIntegral (fact k) | k <- [0..n]]
```

### Problem 5
What does `fingo xs ys = foldr (:) xs ys` do?

**Solution:**
`fingo` is the same as `(++)` - it concatenates two lists. `foldr (:) xs ys` applies `(:)` (cons) to each element of `ys` from right to left, starting with `xs` as the accumulator, effectively prepending all elements of `ys` to `xs` in reverse order, which gives us concatenation.

### Additional Problems

**a) Function `partition`:**
```haskell
-- Using filter
partition :: (a -> Bool) -> [a] -> ([a], [a])
partition p xs = (filter p xs, filter (not . p) xs)

-- Using foldr
partition :: (a -> Bool) -> [a] -> ([a], [a])
partition p = foldr (\x (yes, no) -> if p x then (x:yes, no) else (yes, x:no)) ([], [])
```

**b) `filter` using `foldr`:**
```haskell
filter :: (a -> Bool) -> [a] -> [a]
filter p = foldr (\x xs -> if p x then x:xs else xs) []
```

**c) Function `remove`:**
```haskell
remove :: String -> String -> String
remove first second = foldr (\c acc -> if c `elem` first then acc else c:acc) [] second
```

**Type:** `remove :: String -> String -> String`

**d) Type of `map map`:**
```haskell
map map :: [a -> b] -> [[a] -> [b]]
```

**e) Function `min2`:**
```haskell
min2 :: [Int] -> Int
min2 xs = head . tail . sort $ xs
```

---

## Session 7: Declaring types and type classes

### Problem 1
Define a Haskell datatype `Aexp` for arithmetic expressions.

**Solution:**
```haskell
data Aexp = Var String | Num Integer | Plus Aexp Aexp | Mult Aexp Aexp
  deriving Show
```

### Problem 2
Define a function `eval` that computes the value of an expression given an assignment.

**Solution:**
```haskell
type Assignment = String -> Integer

eval :: Aexp -> Assignment -> Integer
eval (Var x) ass = ass x
eval (Num n) _ = n
eval (Plus e1 e2) ass = eval e1 ass + eval e2 ass
eval (Mult e1 e2) ass = eval e1 ass * eval e2 ass
```

### Problem 3
Provide a better definition for `Encyclopedia` that allows arbitrarily many children.

**Solution:**
```haskell
data Encyclopedia a = Entry String a [Encyclopedia a]
  deriving Show

-- Representing t1 and t2 from Figure 1
t1 = Entry "A" 1 [Entry "B" 3 [], Entry "C" 4 []]
t2 = Entry "A" 1 [
  Entry "B" 3 [Entry "D" 8 []],
  Entry "C" 4 [Entry "E" 9 []],
  Entry "F" 5 []
]
```

### Problem 4
Define a function `layered` that tells us if an encyclopedia is layered.

**Solution:**
```haskell
layered :: Ord a => Encyclopedia a -> Bool
layered (Entry _ v children) = 
  all (\c -> case c of Entry _ vc _ -> vc > v) children &&
  all layered children
```

### Problem 5
Define a typeclass `InVector` for inner product spaces.

**Solution:**
```haskell
class InVector a where
  (&&&) :: a -> a -> a  -- vector sum
  (***) :: a -> a -> Int  -- inner product

instance InVector Bool where
  True &&& True = True
  _ &&& _ = False
  True *** True = 1
  _ *** _ = 0
```

### Additional Problems

**a) Function `balanced`:**
```haskell
data Tree a = Leaf a | Node (Tree a) (Tree a)

numLeaves :: Tree a -> Int
numLeaves (Leaf _) = 1
numLeaves (Node l r) = numLeaves l + numLeaves r

balanced :: Tree a -> Bool
balanced (Leaf _) = True
balanced (Node l r) = 
  abs (numLeaves l - numLeaves r) <= 1 && 
  balanced l && 
  balanced r
```

**b) Function `equiv`:**
```haskell
equiv :: Prop -> Prop -> Bool
equiv p q = all (\s -> eval s p == eval s q) allSubsts
```

**c) Function `foldexp`:**
```haskell
foldexp :: (Int -> a) -> (a -> a -> a) -> Expr -> a
foldexp f g (Val n) = f n
foldexp f g (Add e1 e2) = g (foldexp f g e1) (foldexp f g e2)

eval :: Expr -> Int
eval = foldexp id (+)
```

**d) Instance for `Eq (Maybe a)`:**
```haskell
instance Eq a => Eq (Maybe a) where
  Nothing == Nothing = True
  Just x == Just y = x == y
  _ == _ = False
```

---

## Session 8: Catching up

### Problem 1
Find Haskell expressions with the given types.

**Solution:**
```haskell
-- 1. (Ord a, Num a) => a -> a -> [[Bool]] -> Bool
\a b bs -> a > b && all (all id) bs

-- 2. Num a => (t -> a, t) -> a -> a
\(f, x) y -> f x + y
```

### Problem 2
Fix the `triples` function.

**Solution:**
```haskell
triples :: [(a, a, a)] -> ([a], [a], [a])
triples [] = ([], [], [])
triples ((a, b, c):xs) = 
  let (as, bs, cs) = triples xs
  in (a:as, b:bs, c:cs)
```

### Problem 3
Define a datatype `Box` for nested boxes.

**Solution:**
```haskell
data Box a = RedBox (Box a, Box a) | BlueBox a
  deriving Show

-- Example from Figure 1
exampleBox = RedBox (
  RedBox (BlueBox True, BlueBox False),
  BlueBox True
)

samey :: Eq a => Box a -> Bool
samey (BlueBox _) = True
samey (RedBox (b1, b2)) = 
  case (b1, b2) of
    (BlueBox x, BlueBox y) -> x == y && samey b1 && samey b2
    _ -> samey b1 && samey b2
```

**Type:** `samey :: Eq a => Box a -> Bool`

### Problem 4
Define the `InVector` typeclass.

**Solution:**
```haskell
class InVector a where
  (&&&) :: a -> a -> a
  (***) :: a -> a -> Int

instance InVector Bool where
  True &&& True = True
  _ &&& _ = False
  True *** True = 1
  _ *** _ = 0
```

### Additional Problems

**a) Expression with given type:**
```haskell
\f g h x -> h (f x + g x)
```

**b) Function `frequencies`:**
```haskell
frequencies :: String -> [(Char, Int)]
frequencies [] = []
frequencies (x:xs) = 
  let count = length (filter (== x) (x:xs))
      rest = filter (/= x) xs
  in (x, count) : frequencies rest
```

**c) Function `cfrac`:**
```haskell
cfrac :: Fractional a => a -> Int -> [Int]
cfrac r 0 = []
cfrac r n = 
  let a0 = floor r
      r' = if r - fromIntegral a0 == 0 then 0 else 1 / (r - fromIntegral a0)
  in a0 : cfrac r' (n-1)
```

---

## Session 9: Interactive programming

### Problem 1
What does this program do?

**Solution:**
The program implements the Collatz conjecture sequence. It reads a number and prints the sequence: if the number is even, divide by 2; if odd, multiply by 3 and add 1. It continues until reaching 1.

### Problem 2
Define a value `letters` that receives a string and prints characters one by one with linebreaks.

**Solution:**
```haskell
letters :: IO ()
letters = do
  s <- getLine
  printChars s
  where
    printChars [] = return ()
    printChars (c:cs) = do
      putChar c
      putStrLn ""
      printChars cs
```

### Problem 3
Give another definition of `letters` using `sequence`.

**Solution:**
```haskell
letters :: IO ()
letters = do
  s <- getLine
  sequence_ [putChar c >> putStrLn "" | c <- s]
```

### Problem 4
Define an action `hugorm` that reads n integers and displays their sum.

**Solution:**
```haskell
hugorm :: IO ()
hugorm = do
  putStr "How many numbers would you like to add? "
  n <- readLn
  nums <- sequence [readLn | _ <- [1..n]]
  putStrLn ("The sum is " ++ show (sum nums))
```

### Additional Problems

**a) Function `sumInts`:**
```haskell
sumInts :: Integer -> IO Integer
sumInts acc = do
  n <- readLn
  if n == 0
    then return acc
    else sumInts (acc + n)
```

**b) Function `whileIO`:**
```haskell
whileIO :: Monad m => m a -> (a -> Bool) -> (b -> a -> m b) -> b -> m b
whileIO getIO condF foldF init = do
  x <- getIO
  if condF x
    then whileIO getIO condF foldF =<< foldF init x
    else return init

-- Redefining sumInts
sumInts' :: Integer -> IO Integer
sumInts' = whileIO readLn (/= 0) (\acc x -> return (acc + x))
```

---

## Session 10: Functors

### Problem 1
Define an instance of `Functor` for `UTree`.

**Solution:**
```haskell
data UTree a = Node a [UTree a]

instance Functor UTree where
  fmap f (Node x children) = Node (f x) (map (fmap f) children)
```

### Problem 2
Define an instance of `Functor` for `Arrow-r` where `Arrow-r a = r -> a`.

**Solution:**
```haskell
newtype Arrow r a = Arrow (r -> a)

instance Functor (Arrow r) where
  fmap f (Arrow g) = Arrow (f . g)
```

### Problem 3
Give an alternative recursive definition of `<*>` for lists using `fmap`.

**Solution:**
```haskell
(<*>) :: [a -> b] -> [a] -> [b]
[] <*> _ = []
(f:fs) <*> xs = fmap f xs ++ (fs <*> xs)
```

### Problem 4
Define `prodthree` using applicative functors.

**Solution:**
```haskell
prodthree :: [Int] -> [Int] -> [Int] -> [Int]
prodthree xs ys zs = (*) <$> ((*) <$> xs <*> ys) <*> zs
```

### Additional Problems

**a) `Exp` as `Functor`:**
```haskell
instance Functor Exp where
  fmap f (Var x) = Var (f x)
  fmap f (Val n) = Val n
  fmap f (Add e1 e2) = Add (fmap f e1) (fmap f e2)
  fmap f (Mult e1 e2) = Mult (fmap f e1) (fmap f e2)
```

It's useful when we want to rename variables or transform variable names.

**b) `Exp` as `Applicative`:**
```haskell
instance Applicative Exp where
  pure = Val
  Val f <*> e = fmap f e
  Var f <*> e = Var (f (case e of Var x -> x; _ -> error "Cannot apply"))
  Add f1 f2 <*> e = Add (f1 <*> e) (f2 <*> e)
  Mult f1 f2 <*> e = Mult (f1 <*> e) (f2 <*> e)
```

**c) Function `eval`:**
```haskell
eval :: Exp Name -> Env -> Int
eval (Var x) env = fetch x env
eval (Val n) _ = n
eval (Add e1 e2) env = eval e1 env + eval e2 env
eval (Mult e1 e2) env = eval e1 env * eval e2 env
```

---

## Session 11: Monads

### Problem 1
Explain what `fourfirst` does using the definition of the List monad.

**Solution:**
```haskell
fourfirst xs = do
  x <- xs
  return (4, x)
```

This function takes each element `x` from the list `xs` and creates a pair `(4, x)`. Since we're in the List monad, this gives us a list of all such pairs: `[(4, x1), (4, x2), ..., (4, xn)]` for all elements in `xs`.

Neither influencer is correct - the function doesn't just take the first element, and `x` is not the entire list.

### Problem 2

**a) Define `W` as an `Applicative`:**
```haskell
instance Applicative W where
  pure = Bingo
  Bingo f <*> Bingo x = Bingo (f x)
```

**b) What's wrong with the `wrapadd` definition?**

The definition `wrapadd x (Bingo y) = do Bingo (x+y)` doesn't use the monad properly. The `do` block just returns `Bingo (x+y)` without using bind. A better definition:

```haskell
wrapadd :: Num b => b -> W b -> W b
wrapadd x (Bingo y) = return (x + y)
-- or using bind
wrapadd x (Bingo y) = Bingo y >>= \y' -> return (x + y')
```

### Problem 3
Use the `Maybe` monad to define `eval'` that handles missing variables.

**Solution:**
```haskell
eval' :: Aexp -> [(String, Int)] -> Maybe Int
eval' (Var x) ass = lookup x ass
eval' (Num n) _ = Just n
eval' (Plus e1 e2) ass = do
  v1 <- eval' e1 ass
  v2 <- eval' e2 ass
  return (v1 + v2)
eval' (Mult e1 e2) ass = do
  v1 <- eval' e1 ass
  v2 <- eval' e2 ass
  return (v1 * v2)
```

### Additional Problems

**a) Function `foldM`:**
```haskell
foldM :: Monad m => (t1 -> t2 -> m t2) -> [t1] -> t2 -> m t2
foldM _ [] acc = return acc
foldM f (x:xs) acc = do
  acc' <- f x acc
  foldM f xs acc'
```

**b) Function `minorder`:**
```haskell
minmax :: Ord a => Tree a -> Maybe (a, a)
minmax (Leaf x) = Just (x, x)
minmax (Node l r) = do
  (minL, maxL) <- minmax l
  (minR, maxR) <- minmax r
  if maxL <= minR
    then return (minL, maxR)
    else Nothing

minorder :: Ord a => Tree a -> Maybe a
minorder t = do
  (minVal, _) <- minmax t
  return minVal
```

---

## Session 12: Catching up once more

### Problem 1
Define a function `frequencies` that creates a list of character-frequency pairs.

**Solution:**
```haskell
frequencies :: String -> [(Char, Int)]
frequencies [] = []
frequencies (x:xs) = 
  let count = length (filter (== x) (x:xs))
      rest = filter (/= x) xs
  in (x, count) : frequencies rest
```

**Type:** `frequencies :: String -> [(Char, Int)]`

### Problem 2
Show how to make `Exp` into an instance of `Functor`.

**Solution:**
```haskell
instance Functor Exp where
  fmap f (Var x) = Var (f x)
  fmap f (Val n) = Val n
  fmap f (Add e1 e2) = Add (fmap f e1) (fmap f e2)
  fmap f (Mult e1 e2) = Mult (fmap f e1) (fmap f e2)
```

### Problem 3
Use a monad to write `minorder` (same as Session 11, Problem b).

### Problem 4
Same as Session 11 problems.

### Additional Problems

**a) Function `foldM`:** (Same as Session 11)

**b) Mixed trees:**
```haskell
data MixedTree a b = Empty 
                   | LeafA a 
                   | LeafB b 
                   | NodeA a (MixedTree a b) (MixedTree a b)
                   | NodeB b (MixedTree a b) (MixedTree a b)
  deriving Show

islayered :: MixedTree a b -> Bool
islayered Empty = True
islayered (LeafA _) = True
islayered (LeafB _) = True
islayered (NodeA _ l r) = all isB (children l r) && all islayered (children l r)
  where isB (LeafB _) = True
        isB (NodeB _ _ _) = True
        isB _ = False
        children l r = [l, r]
islayered (NodeB _ l r) = all isA (children l r) && all islayered (children l r)
  where isA (LeafA _) = True
        isA (NodeA _ _ _) = True
        isA _ = False
        children l r = [l, r]
```

---

## Session 13: Lazy evaluation

### Problem 1
Explain why the given evaluation sequence for `x = 1 : (map (1+) x)` is wrong.

**Solution:**
The evaluation is wrong because it assumes `x` is evaluated completely before `map` processes it. With lazy evaluation:
- `take 5 x` forces evaluation of the first 5 elements
- `x = 1 : map (1+) x` means the first element is `1`
- `map (1+) x` starts with `1+1 = 2`, then `1+2 = 3`, etc.
- The correct sequence produces `[1, 2, 3, 4, 5]`, not the duplicated values shown

### Problem 2
Define `fibsfrom` and explain why computing `fib 50` is now easier.

**Solution:**
```haskell
fibsfrom :: Integer -> Integer -> [Integer]
fibsfrom n1 n2 = n1 : fibsfrom n2 (n1 + n2)

fibs :: [Integer]
fibs = fibsfrom 1 1

fib :: Int -> Integer
fib n = fibs !! (n - 1)
```

Computing `fib 50` is now easy because we use memoization through lazy evaluation - each Fibonacci number is computed once and reused.

### Problem 3
Figure out what `indflet` does and why an exception is thrown.

**Solution:**
```haskell
indflet e [] = []
indflet e [x] = [x]
indflet e (x:y:ys) = x : e : indflet e (y:ys)
```

The function inserts `e` between every pair of elements. The exception occurs because `head` forces evaluation of the first element, which requires evaluating the entire list structure, including `undefined`.

### Problem 4
Define `allBinaries` that gives the infinite ordered list of binary strings.

**Solution:**
```haskell
allBinaries :: [String]
allBinaries = "" : [b ++ [d] | b <- allBinaries, d <- ['0','1'], 
                                b /= "" || d == '1']
```

Better solution:
```haskell
allBinaries :: [String]
allBinaries = "" : concat [[b ++ [d] | d <- ['0','1'], 
                                   b == "" || last b == '1' || d == '1'] 
                          | b <- allBinaries]
```

### Additional Problems

**a) Fibonacci using `zipWith`:**
```haskell
fibonacci :: [Integer]
fibonacci = 0 : 1 : zipWith (+) fibonacci (tail fibonacci)
```

**b) Function `fletind`:**
```haskell
fletind :: a -> [a] -> [a]
fletind e [] = []
fletind e [x] = [x]
fletind e (x:y:ys) = x : e : fletind e (y:ys)
```

This doesn't throw an exception because we're not forcing evaluation of `undefined` when taking the head.

**c) Hamming numbers:**
```haskell
hamming :: [Integer]
hamming = 1 : merge (map (*2) hamming) (merge (map (*3) hamming) (map (*5) hamming))
  where
    merge (x:xs) (y:ys)
      | x < y = x : merge xs (y:ys)
      | x > y = y : merge (x:xs) ys
      | otherwise = x : merge xs ys
```

---

## Summary

All solutions have been provided for problems from Sessions 2-13. The solutions demonstrate:
- Basic list operations and pattern matching
- Recursion and higher-order functions
- Type declarations and type classes
- Functors, Applicatives, and Monads
- Lazy evaluation and infinite structures
- IO programming

