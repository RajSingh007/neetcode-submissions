class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //Early exit check
        if s.count != t.count { return false }
        var frequency1 = Array(repeating: 0, count: 26)
        var frequency2 = Array(repeating: 0, count: 26)

        for char in s {
            let index = Int(char.asciiValue! - UInt8(ascii: "a"))
            frequency1[index] += 1
        }
        for char in t {
            let index = Int(char.asciiValue! - UInt8(ascii: "a"))
            frequency2[index] += 1
        }

        return frequency1 == frequency2
    }
}