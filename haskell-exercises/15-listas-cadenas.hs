module Main where

import Data.Char (toUpper, toLower)

-- 15 - Listas y cadenas (Strings son [Char])

toUpperStr :: String -> String
toUpperStr = map toUpper

isPalindrome :: String -> Bool
isPalindrome s = s' == reverse s'
  where s' = map toLower $ filter (/= ' ') s

main :: IO ()
main = do
  putStrLn "=== 15 - Listas y Cadenas ==="
  putStrLn $ "toUpperStr \"hola\" = " ++ show (toUpperStr "hola")
  putStrLn $ "isPalindrome \"Anita lava la tina\" = " ++ show (isPalindrome "Anita lava la tina")
  putStrLn $ "words \"hola mundo desde haskell\" = " ++ show (words "hola mundo desde haskell")
