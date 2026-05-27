module Tipos where

type PaperID = Int
type CitationCount = Int
type Cita = (PaperID, PaperID)  -- (citado, citante)

-- Estructura básica de un paper (solo lo necesario)
data Paper = Paper
  { paperId    :: PaperID
  , categoria  :: String
  , vector     :: [Int]   -- atributos binarios (1433)
  } deriving (Show, Eq)
