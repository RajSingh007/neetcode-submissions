class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        guard !strs.isEmpty else { return [] }
        var processedStrings: Set<String> = []
        var frequencyArr: [[Int]] = Array(repeating: Array(repeating: 0, count: 26), count: strs.count)
        var result: [[String]] = []

        for i in 0..<strs.count {
            for char in strs[i] {
                let index = Int(char.asciiValue! - UInt8(ascii: "a"))
                frequencyArr[i][index] += 1
            }
        }

        for i in 0..<strs.count {
            let s = strs[i]
            guard !processedStrings.contains(s) else { continue }
            
            var currentResult: [String] = [s]
            processedStrings.insert(s)
            
            for j in i+1..<strs.count {
                let t = strs[j]
                if frequencyArr[i] == frequencyArr[j] {
                    currentResult.append(t)
                    processedStrings.insert(t)
                }
            }
            result.append(currentResult)
        }
        return result
    }

    private func isAnagram(s: String, t: String) -> Bool {
        guard s.count == t.count else { return false }
        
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
class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        guard !strs.isEmpty else { return [] }
        var processedStrings: Set<String> = []
        var result: [[String]] = []

        for i in 0..<strs.count {
            let s = strs[i]
            guard !processedStrings.contains(s) else { continue }
            
            var currentResult: [String] = [s]
            processedStrings.insert(s)
            
            for j in i+1..<strs.count where !processedStrings.contains(strs[j]) {
                let t = strs[j]
                if isAnagram(s: s, t: t) {
                    currentResult.append(t)
                    processedStrings.insert(t)
                }
            }
            result.append(currentResult)
        }
        return result
    }

    private func isAnagram(s: String, t: String) -> Bool {
        guard s.count == t.count else { return false }
        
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

Time complexity: O(n2*m)
Auxiliary space: O(n)

Pattern: Hashing / Frequency counting

Step 1 Check if input is emptry early exit with empty array.
Step 2 Initialize an empty [[String]] result to store output and an empty set processedStrings to store each strings after successfully adding in result.
Step 2 Traverse in strs from i with 0 till iput array count
- Consider the current element as a first string s
- If processedStrings contains s then skip the current itratrion
- Otherwise, initalize a currentResult with [s] and insert it in processedStrings
    - Consider str[j] as t
    - Apply isAnagram logic on s and t if returns true add t in currentResult and insert it in processedStrings
    - Append currentResult in result 
Step 3 return result
*/