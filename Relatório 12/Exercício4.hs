data Etapa = NaFila | NoBanho | Concluido
  deriving (Show, Eq)
data Atendimento = Atendimento
  { cliente :: String
  , servico :: String
  , valor   :: Double
  , etapa   :: Etapa
  }

descrever :: Atendimento -> String
descrever atend =
  cliente atend ++ " - " ++ servico atend ++ " - " ++ show (etapa atend)

concluir :: Atendimento -> Atendimento
concluir atend = atend { etapa = Concluido }

arrecadado :: [Atendimento] -> Double
arrecadado atends = sum (map valor (filter (\atend -> etapa atend == Concluido) atends))

main :: IO ()
main = do
  let semFace =
        Atendimento { cliente = "kiko", servico = "banho de agua", valor = 50.0, etapa = NaFila }
  let deusRio =
        Atendimento { cliente = "chaves", servico = "banho de lama", valor = 120.0, etapa = NoBanho }
  let oshira =
        Atendimento { cliente = "seu madruga", servico = "banho de ervas", valor = 80.0, etapa = NaFila }

  let atendimentos = [semFace, deusRio, oshira]
  let atualizados = [concluir semFace, deusRio, concluir oshira]

  putStrLn "| lista original |"
  mapM_ putStrLn (map descrever atendimentos)
  putStrLn "arrecadado:"
  print (arrecadado atendimentos)

  putStrLn "| lista nova |"
  mapM_ putStrLn (map descrever atualizados)
  putStrLn "arrecadado:"
  print (arrecadado atualizados)