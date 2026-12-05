class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //Early exit check
        if s.count != t.count { return false }
        let sChars = Array(s)
        let tChars = Array(t)
        let count = sChars.count
        var hashMap1: [Character: Int] = .init(minimumCapacity: count)
        var hashMap2: [Character: Int] = .init(minimumCapacity: count)

        for i in 0..<sChars.count {
            hashMap1[sChars[i], default: 0] += 1
            hashMap2[tChars[i], default: 0] += 1
        }

        return hashMap1 == hashMap2
    }
}

/*
Algo
Step 1 Early exit if both string count are not same
Step 2 create a hash map for both which contains the count of each Character of both strings
Step 3 return true if all characters of both array contains 2 in hashmap
*/
