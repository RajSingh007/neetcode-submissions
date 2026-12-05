class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //Early exit check
        if s.count != t.count { return false }
        var frequency = Array(repeating: 0, count: 26)

        for char in s {
            let index = Int(char.asciiValue! - UInt8(ascii: "a"))
            frequency[index] += 1
        }
        for char in t {
            let index = Int(char.asciiValue! - UInt8(ascii: "a"))
            if frequency[index] == 0 {
                return false
            }
            frequency[index] -= 1
        }
        
        return true
    }
}

/*
Time complexity: O(n)
Auxiliary space: O(1)

Pattern: Hashing / Frequency counting

Step 1: If the lengths of both strings are different, return false.

Step 2: Initialize a fixed-size frequency array of 26 elements with zeros.

Step 3: Traverse the first string and increment the frequency of each character at its corresponding index.
let index = Int(char.asciiValue! - UInt8(ascii: "a"))


Step 4: Traverse the second string. For each character:
- If its corresponding frequency is zero, return false.
- Otherwise, decrement its frequency by one.

Step 5: Return true, since all character frequencies must be balanced after processing two equal-length strings without allowing any frequency to become negative.
*/
