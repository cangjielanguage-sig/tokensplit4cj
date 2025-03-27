package tokensplit

import std.collection.*

// ReverseMinMatch records dict and dictPath
class ReverseMinMatch {
    var dict: Dict
    let dictPath: String

    public init() {
        dict = Dict()
        dictPath = ""
    }

    public init(newDictPath: String) {
        dict = Dict()
        dictPath = newDictPath
    }

    func setDict(newDict: Dict) {
        dict = newDict
    }

    // loadDict() loads dict that implements the Tokenizer interface
    func loadDict() {
        setDict(Dict(dictPath))
        dict.load()
    }

    // get() returns segmentation that implements the Tokenizer interface
    func get(text: String): ArrayList<String> {
        checkDictIsLoaded(dict)
        let result = ArrayList<String>()
        var startLen = 2
        var tmp = text.trimLeft(" ")
        tmp = tmp.trimRight(" ")
        while (startLen <= tmp.toRuneArray().size) {
            var word: String = ""
            for (w in tmp.toRuneArray().slice(tmp.toRuneArray().size - startLen, startLen)) {
                word = word + w.toString()
            }
            var isFind = false

            while (!isFind) {
                if (tmp.toRuneArray().size == 2) {
                    word = tmp
                } else {
                    if (startLen == (tmp.toRuneArray().size - 1)) {
                        startLen = 1
                        word = ""
                        for (w in tmp.toRuneArray().slice(tmp.toRuneArray().size - startLen, startLen)) {
                            word = word + w.toString()
                        }
                        break
                    }
                }

                if (!dict.records.contains(word)) {
                    startLen++
                    if (startLen > tmp.toRuneArray().size) {
                        break
                    }
                    word = ""
                    for (w in tmp.toRuneArray().slice(tmp.toRuneArray().size - startLen, startLen)) {
                        word = word + w.toString()
                    }
                } else {
                    startLen = 2
                    isFind = true
                }
            }
            result.append(word)
            var s = ""
            for (t in tmp.toRuneArray().slice(0, tmp.toRuneArray().size - word.toRuneArray().size)) {
                s = s + t.toString()
            }
            tmp = s
        }
        return reverse(result)
    }

    // getFrequency() returns token frequency that implements the Tokenizer interface
    func getFrequency(text: String): HashMap<String, Int64> {
        return getFrequency(get(text))
    }
}
