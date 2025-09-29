//: [Previous](@previous)

import Foundation

/*:
 # Section A - 1.1 Twin Primes in a fixed Range
 
 **pseudo code**
        let isPrime(num)
            if num < 2
                return false
            if num == 2
                return false
            if num % 2 == 0
                return false
 
        let sqrtNum = num.sqrtRoot
        for 3...sqrtnum, step by 2
            if num % i == 0
                return false
        return true
 
 
        func twinPrimes(int start, int end) -> [(int, int)]
            var result: [(int, int)] = []
            
            for i in start...end -2
                if isPrime(i) && isPrime(i + 2) [
                    result.append(i, i+2)
            
            if result.isempty
                print(there are no twin primes in the range)
 
            return result
 
    The way I approached this problem is to make a closure that figures out if a number is prime. I did this in closure because it is a repeated calculation that I will perform for every number in the range. In the actual functin itself, I check every number and the number 2 indeces in front in the range to see if they are both primes. If they are, then I add that to the results, and so on and so forth for every other pairing in the range.
 */

let isPrime = { (num: Int) -> Bool in
    if num < 2 {
        return false
    }
    if num == 2 {
        return false
    }
    if num % 2 == 0 {
        return false
    }
    
    let sqrtNum = Int(Double(num).squareRoot())
    for i in 3...sqrtNum where i % 2 != 0 {
        if num % i == 0 {
            return false
        }
    }
    return true
    
}


func twinPrimes(start: Int, end: Int) -> [(Int, Int)] {
    var result: [(Int, Int)] = []
    
    for i in start...end - 2 {
        if isPrime(i) && isPrime(i + 2) {
            result.append((i, i + 2))
        }
    }
    
    if result.isEmpty {
        print("Athul, there are no twin primes in this range")

    }
    return result
    
}

let testPrimes = twinPrimes(start: 20, end: 120)
print(testPrimes)
//: [Next](@next)
