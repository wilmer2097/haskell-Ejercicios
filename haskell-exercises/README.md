Haskell Exercises (temas 11–19)

Archivos incluidos:
- 11-listas-functores.hs       : Conceptos de listas y ejemplos de Functor
- 12-functores-listas.hs      : Ejemplo de Functor (`Box`) y aplicaciones de listas
- 13-recursividad-listas.hs   : Implementaciones recursivas (length, sum, map)
- 14-recursividad-aplicaciones.hs : Quicksort, concat, foldr ejemplos
- 15-listas-cadenas.hs        : Strings y operaciones con cadenas
- 16-bd-dinamicas-externas.hs : BD en memoria (IORef) y guardado/lectura de archivo
- 17-bd-dinamicas-aplicaciones.hs : Aplicación simple con IORef (buscar contacto)
- 18-bd-externas-aplicaciones.hs : Uso de archivos (append / read)
- 19-evaluacion-perezosa.hs    : Demostraciones de evaluación perezosa

Cómo ejecutar (desde la carpeta `pruebashs`):

Ejecutar un ejemplo sin compilar:
```
runhaskell haskell-exercises/11-listas-functores.hs
```

Compilar a binario:
```
ghc --make haskell-exercises/11-listas-functores.hs -o ejercicio11
./ejercicio11
```

Notas:
- Los ejemplos son auto-contenidos y no requieren paquetes externos.
- Algunos crean/leen archivos: `contacts.txt` y `contacts_external.txt`.
- Si algo espera entrada (no debería en estos ejemplos), cierra la ejecución con Ctrl+C.

Si quieres, puedo:
- Convertir ejercicios en versiones interactivas (menú) para practicar.
- Añadir pruebas unitarias con `hspec` o `tasty`.
