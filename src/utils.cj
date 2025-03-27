package tokensplit

import std.collection.*

// checkDictIsLoaded() that checks dict is Loaded
func checkDictIsLoaded(dict: Dict): Bool {
    if (dict.isLoaded == true) {
        return true
    } else {
        throw Exception("Please load dictionary!")
    }
}

// reverse() returns reversed of string ArrayList
func reverse(s: ArrayList<String>): ArrayList<String> {
    var i = 0
    var j = s.size - 1
    while (i < j) {
        var temp = s[i]
        s[i] = s[j]
        s[j] = temp
        i++
        j--
    }
    return s
}

// getFrequency() returns frequency of tokens
func getFrequency(result: ArrayList<String>): HashMap<String, Int64> {
    let resultMap = HashMap<String, Int64>(result.size)
    for (v in result) {
        if (resultMap.contains(v)) {
            resultMap[v]++
        } else {
            resultMap[v] = 1
        }
    }
    return resultMap
}
