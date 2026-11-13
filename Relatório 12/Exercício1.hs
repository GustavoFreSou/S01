data Cafe = Cafe String Double Int
descrever :: Cafe -> String
descrever (Cafe nome preco _) =
  nome ++ " R$ " ++ show preco

forca :: Cafe -> String
forca (Cafe _ _ intensidade)
  | intensidade >= 8 = "forte"
  | intensidade >= 5 = "equilibrado"
  | otherwise        = "suave"

precoDoPedido :: Bool -> Cafe -> Double
precoDoPedido leite (Cafe _ preco _) =
  if leite
    then preco + 2.0
    else preco

main :: IO ()
main = do
  let cafeForte= Cafe "cafe no coador" 18.0 9
  let cafeEquilibrado= Cafe "capuccino" 14.0 6
  let cafeSuave= Cafe "pingado" 12.0 3

  putStrLn "cafes do dia ="
  putStrLn (descrever cafeForte)
  putStrLn (forca cafeForte)
  putStrLn (descrever cafeEquilibrado)
  putStrLn (forca cafeEquilibrado)
  putStrLn (descrever cafeSuave)
  putStrLn (forca cafeSuave)

  putStrLn "preco do cafe caseiro da casa ="
  putStrLn "com leite:"
  print (precoDoPedido True cafeEquilibrado)
  putStrLn "sem leite:"
  print (precoDoPedido False cafeEquilibrado)