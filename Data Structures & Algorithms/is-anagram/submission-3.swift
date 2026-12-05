class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //Early exit check
        if s.count != t.count { return false }
        let sChars = Array(s)
        let tChars = Array(t)
        let count = sChars.count
        var hashMap1: [Character: Int] = .init(minimumCapacity: count)
        var hashMap2: [Character: Int] = .init(minimumCapacity: count)

        for i in 0..<count {
            hashMap1[sChars[i], default: 0] += 1
            hashMap2[tChars[i], default: 0] += 1
        }

        return hashMap1 == hashMap2
    }
}

/*
Algo
Step 1 Early exit if both string count are not same
Step 2 Create a fixed size hash map for both strings which contains the count of each Character of in strings
Step 3 return true if both hashMap are equal
*/
