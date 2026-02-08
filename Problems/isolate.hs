-- isolate ::  Eq a => [a] -> a -> ([a],[a])

isolate [] _ = ([],[])
isolate (y:ys) x = if y == x then (l1,y:l2)
                   else (y:l1,l2)
                   where (l1,l2) = isolate ys x

                      -- l1 list of elements different from x
                      -- l2 list of elements equal to x
                      -- we put the recursive call in a where
                      -- we use a pattern! (l1,l2)
