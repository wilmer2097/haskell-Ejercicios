module Main where

-- 14 - Aplicaciones de recursividad con listas

-- Quicksort (ejemplo clásico recursivo)
qsort :: Ord a => [a] -> [a]
qsort []     = []
qsort (p:xs) = qsort [x | x <- xs, x <= p]
               ++ [p]
               ++ qsort [x | x <- xs, x > p]

-- Concatenar una lista de listas (implementación recursiva)
concat' :: [[a]] -> [a]
concat' []     = []
concat' (x:xs) = x ++ concat' xs

-- Foldr recreado para entender recursión de acumulación
foldr' :: (a -> b -> b) -> b -> [a] -> b
foldr' _ z []     = z
foldr' f z (x:xs) = f x (foldr' f z xs)

main :: IO ()
main = do
  putStrLn "=== 14 - Aplicaciones de recursividad ==="
  putStrLn $ "qsort [3,1,4,1,5,9] = " ++ show (qsort [3,1,4,1,5,9])
  putStrLn $ "concat' [[1,2],[3],[4,5]] = " ++ show (concat' [[1,2],[3],[4,5]])
  putStrLn $ "foldr' (:) [] [[1],[2]] = " ++ show (foldr' (:) [] [[1],[2]])
