module Main where

-- 13 - Recursividad con listas

-- Implementaciones recursivas comunes
length' :: [a] -> Int
length' []     = 0
length' (_:xs) = 1 + length' xs

sum' :: Num a => [a] -> a
sum' []     = 0
sum' (x:xs) = x + sum' xs

map' :: (a -> b) -> [a] -> [b]
map' _ []     = []
map' f (x:xs) = f x : map' f xs

elem' :: Eq a => a -> [a] -> Bool
elem' _ [] = False
elem' v (x:xs) = (v == x) || elem' v xs

main :: IO ()
main = do
  putStrLn "=== 13 - Recursividad con listas ==="
  putStrLn $ "length' [1,2,3,4] = " ++ show (length' [1,2,3,4])
  putStrLn $ "sum' [1,2,3] = " ++ show (sum' [1,2,3])
  putStrLn $ "map' (+1) [1,2,3] = " ++ show (map' (+1) [1,2,3])
  putStrLn $ "elem' 3 [1,2,3] = " ++ show (elem' 3 [1,2,3])
