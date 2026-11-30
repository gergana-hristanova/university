-- import Data.List (sort) -- needed for Ex 2 Version 1

--- Ex 1 ---

uniques :: Eq a => [a] -> [a]
uniques [] = []
uniques (x:xs) = if elem x xs then uniques xs else x : uniques xs

--- Ex 2 ---

--- Version 1
-- straightforward, but I suppose not intended answer
-- insert val lst = sort (lst ++ [val])

--- Version 2
insert :: Ord a => a -> [a] -> [a]
insert val [] = [val]
insert val (x:xs)
    | val <= x  = val : x : xs
    | otherwise = x : insert val xs

--- Ex 3 ---

insertionSort :: Ord a => [a] -> [a]
insertionSort [] = []
insertionSort (x:xs) = insert x (insertionSort xs)

--- Ex 4 ---

-- does not take into account invalid intervals since exercise doesn't require it

longestIntervalSubsets :: (Ord a, Num a) => [(a, a)] -> [(a, a)]
longestIntervalSubsets [] = []
longestIntervalSubsets lst = [i | i <- lst, isSubinterval i maxI]
  where
    maxI = foldl1 (\best curr -> if intervalSize curr > intervalSize best then curr else best) lst
    intervalSize (a, b) = b - a
    isSubinterval (a, b) (c, d) = a >= c && b <= d

--- Ex 5 ---

groupBy :: (Eq a, Eq b) => (a -> b) -> [a] -> [(b, [a])]
groupBy f lst = uniques (map (\x -> (f x, filter (\curr -> f curr == f x) lst)) lst)
