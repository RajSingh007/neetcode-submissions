class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var result = [String: [String]]()

        for s in strs {
            let sortedS = String(s.sorted())
            result[sortedS, default: []].append(s)
        }

        return Array(result.values)
    }
}
