class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var indexHashMap: [Int : Int] = [:]
        
        for (i,n) in nums.enumerated() {
            let remaining = target - n
            if let j = indexHashMap[remaining] {
                return [j,i]
            }
            indexHashMap[n] = i
        }

        return []
    }
}

/*
 Time complexity: O(n) expected
 Auxiliary space: O(n)
 
 Pattern: Hashing / Complement lookup

 Step 1: Initialize an empty hash map to store each number and its corresponding index.

 Step 2: Traverse the nums array along with its indices.
 - Calculate the complement: remaining = target - currentNumber.
 - If the complement exists in the hash map, return its stored index and the current index.
 - Otherwise, store the current number and its index in the hash map.
 
 Step 3: Return an empty array if no valid pair is found.
*/
