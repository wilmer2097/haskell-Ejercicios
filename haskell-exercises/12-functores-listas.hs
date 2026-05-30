module Main where

-- 12 - Ejemplo de functores y aplicaciones de listas

-- Ejemplo simple de un tipo contenedor y su instancia Functor
data Box a = Box a deriving Show

instance Functor Box where
  fmap f (Box x) = Box (f x)

-- Las listas ya son Functor en Haskell (fmap == map)
applyList :: [Int]
applyList = fmap (*2) [1,2,3,4]

main :: IO ()
main = do
  putStrLn "=== 12 - Functores y Aplicaciones de listas ==="
  putStrLn $ "Box 2 con fmap (+1): " ++ show (fmap (+1) (Box 2))
  putStrLn $ "fmap (*2) [1,2,3,4] = " ++ show applyList
  putStrLn "Ejercicio: crear tu propio contenedor y hacerlo Functor."
