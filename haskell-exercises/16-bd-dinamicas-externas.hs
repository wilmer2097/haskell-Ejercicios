module Main where

import Data.IORef
import System.Directory (doesFileExist)
import Control.Monad (when)

-- 16 - Base de Datos dinámicas y externas (ejemplos sencillos)

type Contact = (String, String) -- (nombre, teléfono)

initDB :: IO (IORef [Contact])
initDB = newIORef []

addContact :: IORef [Contact] -> String -> String -> IO ()
addContact db name phone = modifyIORef db (++ [(name,phone)])

listContacts :: IORef [Contact] -> IO [Contact]
listContacts = readIORef

saveContacts :: FilePath -> [Contact] -> IO ()
saveContacts file contacts = writeFile file (unlines (map (\r -> fst r ++ "," ++ snd r) contacts))

loadContacts :: FilePath -> IO [Contact]
loadContacts file = do
  ex <- doesFileExist file
  if not ex then return [] else do
    content <- readFile file
    let rows = lines content
    return $ map (\row -> let (n,rest) = break (==',') row in (n, drop 1 rest)) rows

main :: IO ()
main = do
  putStrLn "=== 16 - BD dinámicas y externas ==="
  db <- initDB
  addContact db "Ana" "555-0101"
  addContact db "Luis" "555-0202"
  cs <- listContacts db
  putStrLn $ "En memoria: " ++ show cs
  saveContacts "contacts.txt" cs
  putStrLn "Guardados en contacts.txt"
  loaded <- loadContacts "contacts.txt"
  putStrLn $ "Leídos del archivo: " ++ show loaded
