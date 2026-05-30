module Main where

import Data.IORef

-- 17 - Aplicaciones con Base de datos dinámicas

type Contact = (String, String)

initDB :: IO (IORef [Contact])
initDB = newIORef []

addContact :: IORef [Contact] -> Contact -> IO ()
addContact db c = modifyIORef db (++ [c])

findPhone :: IORef [Contact] -> String -> IO (Maybe String)
findPhone db name = do
  cs <- readIORef db
  return $ lookup name cs

main :: IO ()
main = do
  putStrLn "=== 17 - Aplicaciones BD dinámicas ==="
  db <- initDB
  addContact db ("María","111")
  addContact db ("Pedro","222")
  m <- findPhone db "María"
  putStrLn $ "Teléfono de María: " ++ show m
  m2 <- findPhone db "NoExiste"
  putStrLn $ "Teléfono de NoExiste: " ++ show m2
