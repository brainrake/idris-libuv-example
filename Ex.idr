module Ex

import IUV

--runUV : ContT IO

main : IO ()
main = do
  --runUV $ do
      putStrLn "begin"
      setTimeout 1000 $ do
        putStrLn $ "delayed"
      putStrLn "end"
