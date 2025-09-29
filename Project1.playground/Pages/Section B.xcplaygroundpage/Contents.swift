import UIKit

/*:
 # Section B - 1.3 Is my Password Correct?

**Pseudo-code:**
 
    Function isPasswordCorrect(String input) -> Bool
        guard input.count >= 5 else:
            return false
        bool hasUpperCase = false
        bool hasLowerCase = false
        for char in input
            if char.isUpperCase
                hasUpperCase = true
            if "!@#$%^&*".contains(char)
                hasSpecialChar = true
        guard hasUpperCase && hasSpecialChar else
                return false
        return true

 The functions that I'm using in this excercise are multiple guards, a for loop, and an if statement. I use guards because it's easier to check for the failure condition rather than nesting multiple if statements. I used a for loop because I need to parse through each character in the string to see if any of them are special characters and if any of the characters are uppercase.
 
 There is only 1 parameter in this function and it is the string to take in an input password. The other variables that I have are booleans that denote whether or not the input string has a special char or uppercase letter. The boolean values are defaulted to false and then turned true when a special char or uppercase letter is found.
 */


func isPasswordCorrect(input: String) -> Bool {
    guard input.count >= 5 else {
        return false
    }
    var hasUpperCase = false;
    var hasSpecialChar = false
    for char in input {
        if char.isUppercase {
            hasUpperCase = true
        }
        if "!@#$%^&".contains(char) {
            hasSpecialChar = true
        }
    }
    guard hasUpperCase && hasSpecialChar else {
        return false
    }
    return true
}


var password1 = "Password1!"
print(isPasswordCorrect(input: password1))
var password2 = "pasw1"
print(isPasswordCorrect(input: password2))
var password3 = "PASSWORD!"
print(isPasswordCorrect(input: password3))
var password4 = "goOdPassword$463"
print(isPasswordCorrect(input: password4))
