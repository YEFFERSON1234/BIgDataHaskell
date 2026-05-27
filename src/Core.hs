module Core (mapReduce, parMapReduce, chunksOf) where

import Control.Parallel.Strategies
import Control.DeepSeq (NFData)

-- Versión secuencial de MapReduce (útil para pruebas)
mapReduce :: (a -> b) -> ([b] -> c) -> [a] -> c
mapReduce mapper reducer = reducer . map mapper

-- Divide una lista en chunks de tamaño n
chunksOf :: Int -> [a] -> [[a]]
chunksOf _ [] = []
chunksOf n xs = take n xs : chunksOf n (drop n xs)

-- Versión paralela con chunks: aplica mapper a cada chunk en paralelo,
-- luego concatena y aplica reducer.
parMapReduce :: NFData b => Int -> (a -> b) -> ([b] -> c) -> [a] -> c
parMapReduce chunkSize mapper reducer xs =
  let chunks = chunksOf chunkSize xs
      mappedChunks = parMap rdeepseq (map mapper) chunks
  in reducer (concat mappedChunks)
