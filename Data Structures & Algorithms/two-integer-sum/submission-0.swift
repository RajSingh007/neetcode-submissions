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
