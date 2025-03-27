package tokensplit

import std.collection.*

// ReverseMaxMatch records dict and dictPath
class ReverseMaxMatch {
    var dict: Dict
    let dictPath: String
    let wordFilter: WordFilter
    var enabledFilterStopToken: Bool
    var stopTokens: StopTokens

    public init() {
        dict = Dict()
        dictPath = ""
        wordFilter = NumAndLetterWordFilter()
        enabledFilterStopToken = false
        stopTokens = StopTokens()
    }

    public init(newDictPath: String) {
        dict = Dict()
        dictPath = newDictPath
        wordFilter = NumAndLetterWordFilter()
        enabledFilterStopToken = false
        stopTokens = StopTokens()
    }

    func setDict(newDict: Dict) {
        dict = newDict
    }

    func setEnabledFilterStopToken(newEnabledFilterStopToken: Bool) {
        enabledFilterStopToken = newEnabledFilterStopToken
    }

    func setstopTokens(newStopTokens: StopTokens) {
        stopTokens = newStopTokens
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
        var startLen = dict.maxLen
        var tmp = text.trimLeft(" ")
        tmp = tmp.trimRight(" ")
        while (tmp.toRuneArray().size > 0) {
            if (tmp.toRuneArray().size < startLen) {
                startLen = tmp.toRuneArray().size
            }

            var word: String = ""
            for (w in tmp.toRuneArray().slice(tmp.toRuneArray().size - startLen, startLen)) {
                word = word + w.toString()
            }
            var isFind = false

            while (!isFind) {
                if (word.toRuneArray().size == 1) {
                    break
                }

                if (!dict.records.contains(word)) {
                    var s = ""
                    for (w in word.toRuneArray().slice(1, word.toRuneArray().size - 1)) {
                        s = s + w.toString()
                    }
                    word = s
                } else {
                    isFind = true
                }

                if (wordFilter.filter(word)) {
                    isFind = true
                }
            }

            if (enabledFilterStopToken && !stopTokens.isStopToken(word)) {
                result.append(word)
            }
            if (!enabledFilterStopToken) {
                result.append(word)
            }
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
