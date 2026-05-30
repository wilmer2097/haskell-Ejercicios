module Main where

-- 19 - Estrategia de evaluación perezosa
-- Demostraciones sencillas de pereza (lazy evaluation)

main :: IO ()
main = do
  putStrLn "=== 19 - Evaluación perezosa ==="
  let ones = 1 : ones
  putStrLn $ "take 5 (repeat 1) = " ++ show (take 5 ones)

  let s = 1 : undefined
  putStrLn $ "take 1 (1 : undefined) = " ++ show (take 1 s)

  putStrLn $ "take 10 [0..] = " ++ show (take 10 [0..])
  putStrLn "Nota: Haskell evalúa solo lo necesario."
