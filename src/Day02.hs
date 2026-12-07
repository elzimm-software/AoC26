module Day02 (solve) where

solve :: String -> (String, String)
solve input = (show (part1 nums), "")
  where
    nums = parse input

part1 :: [Int] -> Int
part1 xs = getDistance 0 (head xs) + sumDistances xs

parse :: String -> [Int]
parse = map colorToNum . head . lines
  where
    colorToNum c = case c of
      'r' -> 0
      'o' -> 1
      'y' -> 2
      'g' -> 3
      'b' -> 4
      'v' -> 5
      _ -> error ("unexpected character: " ++ show c)

sumDistances :: [Int] -> Int
sumDistances xs = sum (zipWith getDistance xs (drop 1 xs))

getDistance :: Int -> Int -> Int
getDistance x y = (y - x - 1) `mod` 6 + 1
