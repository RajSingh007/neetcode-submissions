class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var frequencyDict: [[Int] : [String]] = [:]

        for i in 0..<strs.count {
            var frequency = Array(repeating: 0, count: 26)
            for char in strs[i] {
                let index = Int(char.asciiValue! - UInt8(ascii: "a"))
                frequency[index] += 1
            }
            frequencyDict[frequency, default: []].append(strs[i])
        }

        return frequencyDict.map({ $0.value })
    }
}
/*
Time complexity: O(n × m) expected
Auxiliary space: O(n)
Pattern: Hashing / Frequency counting

Where:
- n = Number of strings.
- m = Maximum length of a string (assuming nonempty strings).
Step 1: Initialize an empty hash map where the key is a character frequency array and the value is an array of strings belonging to the same anagram group.

Step 2: Traverse each string in the input array.
- Initialize a fixed-size frequency array of 26 elements with zeros.
- Traverse each character of the current string and increment its corresponding frequency.
- Use the frequency array as the key in the hash map.
- Append the current string to the corresponding group. If the key does not exist, initialize an empty group before appending.
Step 3: Return all the values of the hash map as the result.
*/