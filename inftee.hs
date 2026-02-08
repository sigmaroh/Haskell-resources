data DBTree = T DBTree Double DBTree
    deriving (Show)

inftree :: Double -> DBTree
inftree n = T (inftree (n/2)) n (inftree (n*2))

-- Example: Tree starting at 10.0
tree10 :: DBTree
tree10 = inftree 10.0
