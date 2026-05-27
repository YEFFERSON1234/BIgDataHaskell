module Main where

import Tipos
import Recomendador
import Parser
import Datos (usuarioLeidos)
import System.Environment

main :: IO ()
main = do
  args <- getArgs
  let n = if null args then 10 else read (head args)
      chunkSize = 500  -- ajusta según tu CPU (número de citas por chunk)

  putStrLn "📥 Cargando dataset CORA..."
  citas <- parsearCitas "data/cora/cora.cites"
  putStrLn $ "✅ Citas cargadas: " ++ show (length citas)

  putStrLn "\n⚡ Ejecutando recomendación paralela con MapReduce..."
  let recomendados = recomendarParalelo chunkSize citas usuarioLeidos n

  putStrLn $ "\n🎓 TOP " ++ show n ++ " PAPERS MÁS CITADOS (RECOMENDADOS):"
  mapM_ (\(id, cnt) -> putStrLn $ "Paper " ++ show id ++ " → " ++ show cnt ++ " citas") recomendados
