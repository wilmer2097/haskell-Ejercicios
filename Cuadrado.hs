-- Cuadrado.hs
-- Ejemplo en Haskell: función "cuadrado", versión polimórfica
-- y notas sobre evaluación y ejecución.
--
-- Instrucciones rápidas:
--  - Ejecutar sin compilar: runhaskell Cuadrado.hs
--  - Compilar con GHC: ghc --make Cuadrado.hs -o Cuadrado
--  - Ejecutar compilado: .\Cuadrado.exe
--  - En GHCI: ghci Cuadrado.hs  luego ejecutar `main` o probar expresiones

module Main where

-- Firma: toma un Int y devuelve un Int
cuadrado :: Int -> Int
cuadrado x = x * x

-- Versión polimórfica: funciona con cualquier tipo que implementa Num
cuadradoNum :: Num a => a -> a
cuadradoNum x = x * x

main :: IO ()
main = do
    -- Evaluación paso a paso (resumen):
    -- 1) La expresión 'cuadrado (1+2)' se expande a '(1+2) * (1+2)'.
    -- 2) Haskell usa evaluación perezosa con sharing (call-by-need):
    --    la suma '(1+2)' se evaluará sólo cuando haga falta y su
    --    resultado se reutilizará si aparece varias veces.
    -- 3) Aquí la suma se evalúa a 3 y la multiplicación da 9.
    let resultado = cuadrado (1 + 2)
    putStrLn $ "El cuadrado de 3 es: " ++ show resultado
    putStrLn "Presione Enter para terminar..."
    _ <- getLine
    return ()

-- Ejemplos para probar en GHCI:
-- > cuadrado 3
-- 9
-- > cuadradoNum 2.5
-- 6.25
-- > let y = cuadrado (1+2)   -- 'y' es perezoso: no se evalúa hasta usarlo
-- > y

-- Nota:
--  - Con expresiones puras el resultado es el mismo independientemente
--    del modelo de evaluación; la diferencia importa con efectos o
--    expresiones que divergen.
--  - Para usar enteros arbitrarios usa 'Integer' en lugar de 'Int'.
