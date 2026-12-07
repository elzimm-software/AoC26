module Main (main) where

import qualified Day01
import qualified Day02
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main = do
  args <- getArgs
  case args of
    [day, path] -> do
      solver <- maybe (die ("unknown day: " ++ day)) pure (lookup day solvers)
      (p1, p2) <- solver <$> readFile path
      putStrLn p1
      putStrLn p2
    _ -> die "usage: aoc_hs <day> <input file>"

solvers :: [(String, String -> (String, String))]
solvers =
  [
    ("1", Day01.solve),
    ("2", Day02.solve)
  ]
