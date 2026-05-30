module Main where

-- 11 - Conceptos de listas y functores
-- Ejemplos básicos de listas: construcción, acceso, comprensión y funciones comunes.

safeHead :: [a] -> Maybe a
safeHead []    = Nothing
safeHead (x:_) = Just x

second :: [a] -> Maybe a
second (_:y:_) = Just y
second _       = Nothing

sumList :: Num a => [a] -> a
sumList = foldr (+) 0

listComp :: [Int]
listComp = [x * 2 | x <- [1..10], odd x]

-- Las listas son instancias de Functor: fmap es equivalente a map
mapExample :: [Int]
mapExample = fmap (+1) [1,2,3]

main :: IO ()
main = do
  putStrLn "=== 11 - Listas y Functores ==="
  putStrLn $ "Lista de ejemplo: " ++ show [1,2,3,4]
  putStrLn $ "safeHead [10,20] = " ++ show (safeHead [10,20])
  putStrLn $ "second [10,20,30] = " ++ show (second [10,20,30])
  putStrLn $ "sumList [1..5] = " ++ show (sumList [1..5])
  putStrLn $ "Comprensión (x*2 para impares 1..10): " ++ show listComp
  putStrLn $ "map (+1) [1,2,3] = " ++ show mapExample
  putStrLn $ "fmap (*2) [1,2,3] = " ++ show (fmap (*2) [1,2,3])
