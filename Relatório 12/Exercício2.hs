pesoMaximo :: Double
pesoMaximo = 10.0
--pesoMaximo = 12.0
data Encomenda = Encomenda
  { destinatario :: String
  , peso         :: Double
  , frete        :: Double
  }

descrever :: Encomenda -> String
descrever enc =
  destinatario enc ++ " | " ++ show (peso enc) ++ " kg - frete R$ " ++ show (frete enc)

cabemNaVassoura :: [Encomenda] -> [Encomenda]
cabemNaVassoura encs = filter (\enc -> peso enc <= pesoMaximo) encs

totalDeFretes :: [Encomenda] -> Double
totalDeFretes encs = sum (map frete encs)

main :: IO ()
main = do
  let encomendas =
        [ Encomenda { destinatario = "chaves", peso = 3.5, frete = 12.0 }
        , Encomenda { destinatario = "kiko", peso = 6.0, frete = 18.0 }
        , Encomenda { destinatario = "chiquinha", peso = 14.0, frete = 30.0 }
        , Encomenda { destinatario = "seu madruga", peso = 11.5, frete = 25.0 }
        , Encomenda { destinatario = "dona florinda", peso = 2.0, frete = 9.5 }
        ]

  putStrLn "|todas as encomendas|"
  mapM_ putStrLn (map descrever encomendas)

  putStrLn "|cabem na vassoura da bruxa do 71| "
  mapM_ putStrLn (map descrever (cabemNaVassoura encomendas))

  putStrLn "|total de fretes|"
  print (totalDeFretes (cabemNaVassoura encomendas))