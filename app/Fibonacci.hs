fibonacci :: Int -> Int
fibonacci 0 = 0
fibonacci 1 = 1
fibonacci n = fibonacci (n - 1) + fibonacci (n - 2)

showFibonacci :: Int -> IO ()
showFibonacci 1 = putStr "1 "
showFibonacci n = do
  showFibonacci(n - 1)
  putStr (show (fibonacci n) ++ " ")

main = do
  putStrLn "Enter a number:"
  n <- readLn :: IO Int
  showFibonacci n
  putStrLn ""
