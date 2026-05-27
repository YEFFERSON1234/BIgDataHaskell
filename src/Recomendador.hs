module Recomendador where

import Tipos
import Core
import Data.Map.Strict (Map, fromListWith, toList)
import Data.List (sortOn)

-- Filtra las citas que apuntan a papers que el usuario NO conoce
filtrarLeidos :: [PaperID] -> [Cita] -> [Cita]
filtrarLeidos leidos = filter (\(destino, _) -> not (destino `elem` leidos))

-- Mapper: emite (paper_destino, 1)
mapperCita :: Cita -> (PaperID, CitationCount)
mapperCita (destino, _) = (destino, 1)

-- Reducer: suma los contadores por clave
reducerCitas :: [(PaperID, CitationCount)] -> Map PaperID CitationCount
reducerCitas = fromListWith (+)

-- Recomendación secuencial (sin paralelismo explícito)
recomendar :: [Cita] -> [PaperID] -> Int -> [(PaperID, CitationCount)]
recomendar citas leidos n =
  let citasFiltradas = filtrarLeidos leidos citas
      pares = map mapperCita citasFiltradas
      conteoMap = reducerCitas pares
      ordenados = reverse $ sortOn snd (toList conteoMap)
  in take n ordenados

-- Recomendación paralela (usando parMapReduce)
recomendarParalelo :: Int -> [Cita] -> [PaperID] -> Int -> [(PaperID, CitationCount)]
recomendarParalelo chunkSize citas leidos n =
  let citasFiltradas = filtrarLeidos leidos citas
      conteoMap = parMapReduce chunkSize mapperCita reducerCitas citasFiltradas
      ordenados = reverse $ sortOn snd (toList conteoMap)
  in take n ordenados
