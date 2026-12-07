module Day01 (solve, part1, part2) where

import qualified Data.IntMap.Strict as IM
import Data.List (sortOn)
import Data.Ord (Down (..))

solve :: String -> (String, String)
solve input = (show (part1 nums), show (part2 nums))
  where
    nums = parse input

parse :: String -> [Int]
parse = map read . lines

part1 :: [Int] -> Int
part1 = productOf 3 Down

part2 :: [Int] -> Int
part2 = productOf 3 id

productOf :: Ord k => Int -> (Int -> k) -> [Int] -> Int
productOf n key = product . take n . map fst . sortOn (key . snd) . IM.toList . countFreq

countFreq :: [Int] -> IM.IntMap Int
countFreq xs = IM.fromListWith (+) [(x, 1) | x <- xs]
