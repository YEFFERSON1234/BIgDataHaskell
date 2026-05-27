module Parser where

import Tipos

-- Lee el archivo cora.cites (formato: "citado\tcitante" o "citado citante")
parsearCitas :: FilePath -> IO [Cita]
parsearCitas archivo = do
  contenido <- readFile archivo
  let lineas = filter (not . null) (lines contenido)  -- eliminar líneas vacías
      parsearLinea linea =
        case words linea of
          [a, b] -> (read a, read b)
          _ -> error $ "Línea inválida (se esperaban dos números): " ++ linea
  return $ map parsearLinea lineas

-- Si necesitas parsear cora.content (opcional, no se usa en el main)
parsearPapers :: FilePath -> IO [Paper]
parsearPapers archivo = do
  contenido <- readFile archivo
  return $ map procesarLinea (lines contenido)
  where
    procesarLinea linea =
      case words linea of
        [] -> error "Línea vacía"
        (idStr:resto) ->
          let pid = read idStr :: Int
              vector = map read (take 1433 resto) :: [Int]
              categoria = last resto
          in Paper pid categoria vector