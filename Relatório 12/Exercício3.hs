data Esboco = Esboco
  { titulo  :: String
  , tecnica :: String
  , horas   :: Int
  }
esbocoMaisRecente :: [Esboco] -> String
esbocoMaisRecente []    = "Caderno vazio."
esbocoMaisRecente (e:_) = titulo e ++ " (" ++ tecnica e ++ ")"

contarEsbocos :: [Esboco] -> Int
contarEsbocos []        = 0
contarEsbocos (_:resto) = 1 + contarEsbocos resto

horasDesenhando :: [Esboco] -> Int
horasDesenhando []        = 0
horasDesenhando (e:resto) = horas e + horasDesenhando resto

main :: IO ()
main = do
  let caderno =
        [ Esboco { titulo = "ruinas", tecnica = "carvao", horas = 5 }
        , Esboco { titulo = "criatura", tecnica = "posca", horas = 8 }
        , Esboco { titulo = "paisagem sombria", tecnica = "grafite", horas = 3 }
        ]

  putStrLn "| caderno de desenhos |"
  putStrLn (esbocoMaisRecente caderno)
  print (contarEsbocos caderno)
  print (horasDesenhando caderno)

  putStrLn "| caderno vazio |"
  putStrLn (esbocoMaisRecente [])

  let cadernoNovo = Esboco { titulo = "torre", tecnica = "posca", horas = 6 } : caderno

  putStrLn "| Caderno novo |"
  putStrLn (esbocoMaisRecente cadernoNovo)
  print (contarEsbocos cadernoNovo)

  putStrLn "| Caderno anterior |"
  putStrLn (esbocoMaisRecente caderno)
  print (contarEsbocos caderno)

  --putStrLn (titulo (head []))