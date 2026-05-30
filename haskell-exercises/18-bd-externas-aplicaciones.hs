module Main where

import System.Directory (doesFileExist)

-- 18 - Aplicaciones con Base de datos externas (archivo simple)

type Contact = (String, String)

saveContactAppend :: FilePath -> Contact -> IO ()
saveContactAppend file (n,p) = appendFile file (n ++ "," ++ p ++ "\n")

loadContacts :: FilePath -> IO [Contact]
loadContacts file = do
  ex <- doesFileExist file
  if not ex then return [] else do
    content <- readFile file
    return $ map (\row -> let (n,rest) = break (==',') row in (n, drop 1 rest)) (lines content)

main :: IO ()
main = do
  putStrLn "=== 18 - BD externas (archivo) ==="
  -- Añadimos un contacto de ejemplo (append)
  saveContactAppend "contacts_external.txt" ("Nuevo","999")
  putStrLn "Añadido contacto a contacts_external.txt"
  cs <- loadContacts "contacts_external.txt"
  putStrLn $ "Contenido del archivo: " ++ show cs
