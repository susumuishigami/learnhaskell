-- ハノイの塔の問題を解く関数
-- moves: 円盤の枚数
-- source: 移動元 (例: 'A')
-- target: 移動先 (例: 'C')
-- auxiliary: 補助の杭 (例: 'B')
hanoi :: Int -> Char -> Char -> Char -> IO ()
hanoi 1 source target auxiliary = putStrLn $ "Move disk 1 from " ++ [source] ++ " to " ++ [target]
hanoi n source target auxiliary = do
  hanoi (n-1) source auxiliary target
  putStrLn $ "Move disk " ++ show n ++ " from " ++ [source] ++ " to " ++ [target]
  hanoi (n-1) auxiliary target source
main = hanoi 3 'A' 'C' 'B'