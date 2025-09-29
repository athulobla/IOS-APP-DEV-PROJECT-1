//: [Previous](@previous)

import Foundation

/*:
 # Section C: 1.2 - Longest Subsequence
 
 **Pseudo-code**
    
    func longestSubsequence(_ inputNums: [Int]) -> ([Int], Int)
        let inputSorted = inputNums.sort()
        var longestSequence: [Int] = []
        var currentSequence: [Int] = [inputSorted[0]]
        for num in inputSorted.count-1
            if inputSorted[num] = inputSorted[num+1]-1
                consecutiveNums.append(num)
            else
                if currentSequence.count > longestSeqeuence.count
                    longestSequence = currentSequence
            currentSequence = [inputSorted[num]
        if currentsequence.count > longestSequence.count
            longestSequence = currentSequence
        return (consectuiveNums, consecutiveNums.count)
 
 The most complex thing in this coding problem is return multiple values, one for all the consecutive numbers, and one for the count of how many consective numbers there are. In order to do that, I have to return a Tuple of an array of Ints and an Int.
 
 I start off the function by sorting the input array with the .sorted() fuction, which creates a new array of the sorted nums. I then declare an empty array of ints that represnts the largest substring of consective numbers and one to denote the current sequence of consecutive ints. I then use a for loop to parse through the sorted array and see if the current index is equal to the value at the next index - 1 (if they are consecutive). If that condition is true, then I add that index to the current consecutive array. Once the consecutive indexes in the sorted array aren't consecutive, it checks to see if the currentSequence is longer than the longest Consecutive sequence, and replaces the longestConsecutive sequence if true.

*/

func longestSubsequence(_ inputNums: [Int]) -> ([Int], Int) {
    guard !inputNums.isEmpty else {
        return ([], 0)
    }
    
    let sortedInput = inputNums.sorted()
    var longestSequence: [Int] = []
    var currentSequence: [Int] = [sortedInput[0]]
    
    for num in 1..<sortedInput.count {
        if sortedInput[num] == sortedInput[num - 1] + 1 {
            currentSequence.append(sortedInput[num])
        } else {
            if currentSequence.count > longestSequence.count {
                longestSequence = currentSequence
            }
            currentSequence = [sortedInput[num]]
        }
    }
    
    if currentSequence.count > longestSequence.count {
        longestSequence = currentSequence
    }
    return(longestSequence, longestSequence.count)
}


print(longestSubsequence([9, 4, 10, 2, 7, 3, 5, 1]))
//: [Next](@next)
