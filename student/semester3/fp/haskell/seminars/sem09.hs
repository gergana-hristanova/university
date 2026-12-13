--- Ex 1 ---

compress::Eq a => [a] -> [(a, Int)]
compress [] = []
compress lst = (head x, length x) : compress y
    where x = takeWhile (\x -> x == head lst) lst
          y = dropWhile (\x -> x == head lst) lst

--- Ex 2 ---

maxRepeated::Eq a => [a] -> Int
maxRepeated lst = maximum (map snd (compress lst))

--- Ex 3 ---

makeSet :: Eq a => [a] -> [a]
makeSet [] = []
makeSet (x:xs) = x : makeSet (filter (\y -> y /= x) xs)

--- Ex 5 ---

maxDistance::(Ord a, Floating a) => [(a, a)] -> a
maxDistance lst = maximum [dist p1 p2 | p1<-lst, p2<-lst]
    where dist (x1, y1) (x2, y2) = sqrt ((x1-x2)^2 + (y1 - y2)^2)

--- Ex 6 ---

mostFrequent::(Eq a, Ord a) => [a] -> a
mostFrequent lst = undefined

sortBy::(a -> a -> Bool) -> [a] -> [a]
sortBy p lst = undefined

specialSort lst = sortBy (\l1 l2 -> mostFrequent l1 < mostFrequent l2) lst

-- >>> specialSort ["moo", "bee", "eve", "abracadabra", "abcdefg", "mama", "z"]