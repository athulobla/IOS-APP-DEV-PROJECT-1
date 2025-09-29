//: [Previous](@previous)

import Foundation

/*:
 # Section D: 1.1 Rock, Paper, Scissors
 
 **psuedo-code:**
 
    Enum choices: CaseIterable
        case rock
        case paper
        case scissors
 
        func turn(computerChoice: choices) -> result
            if self = computerChoice
                return .tie
            switch (self, computerChoice)
                case (rock, scissors), (paper, rock), (scissors, paper)
                    return .win
                default
                    return .lose
    
    Enum result
        case win
        case lose
        case tie
 
 
    func rockPaperScissors(String: choice)
        guard choice = "rock" || "paper" || "scissors" else:
            print("Not a valid choice")
        
        let userChoice: choices = nil
        if (choice == "rock")
            userChoice = choice.rock
        else if (choice == paper)
            userChoice = choice.paper
        else if (choice == scissors)
            userChoice = choice.scissors
 
        let compChoice = choice.allCases.randomElement()
        
        let result = userChoice.turn(compChoice!)
        
        switch result
            case .win
                print(you win)
            case .lose
                print(computer win)
            case .tie
                print(it's a tie)
 
    There are 2 enumerations that make up most of the logic for the game. the first one is a results enumeration that denotes the 3 outcomes for the game and is used to determine which print statement to output. The second enumeration is denotes the possible choice of either rock paper or scissors and then a function to determine what the outcome of the game is. The function compares another Choice enumeration to itself using a tuple.
 
    For the actual game, the functin takes in a string denoting the user's choice of move. it then assigns an Choice case to the string if it matches. then the computer randomly picks a choice using the .allCases.randomElement() function. This returns an optional. Then we determine a result using the turn function in the Choices enumeration, comparing the user's choice to the computer choice. Finally, using a swtich statement, we print out the results
    
 */

enum Result {
    case win
    case lose
    case tie
}

enum Choices: CaseIterable {
    case rock
    case paper
    case scissors
    
    func turn(_ computerChoice: Choices) -> Result {
        if self == computerChoice {
            return .tie
        }
        switch (self, computerChoice) {
            case (.rock, .paper), (.paper, .rock), (.scissors, .paper):
                return .win
            default:
                return .lose
        }
    }
}


func rockPaperScissors(_ userInput: String) {
    let userChoice: Choices
    switch userInput {
        case "rock":
            userChoice = .rock
        case "paper":
            userChoice = .paper
        case "scissors":
            userChoice = .scissors
        default:
            print("Enter a valid choice")
            return
    }
    
    let computerChoice = Choices.allCases.randomElement()
    
    let result = userChoice.turn(computerChoice!)
    
    switch result {
        case .win:
        print("You win!")
        case .lose:
            print("Computer Wins!")
        case .tie:
            print("It's a tie!")
    }
}

rockPaperScissors("rock")
rockPaperScissors("paper")
rockPaperScissors("scissors")

//: [Next](@next)
