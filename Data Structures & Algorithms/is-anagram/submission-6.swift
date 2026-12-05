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

        for item in frequency {
            if item != 0 { return false }
        }
        
        return true
    }
}

/*
Algo
Step 1 Early exit if both string count are not same
Step 2 Create a fixed size hash map for both strings which contains the count of each Character of in strings
Step 3 return true if both hashMap are equal
*/
