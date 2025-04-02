package tokensplit

import std.collection.*

class BiDirectionalMinMatch {
    let dict: Dict
    let dictPath: String
    let bigramDictPath: String
    let bigramDic: BigramDict
    var MMScore: Float64
    var RMMScore: Float64
    let MM: MinMatch
    let RMM: ReverseMinMatch

    public init() {
        dict = Dict()
        dictPath = ""
        bigramDictPath = ""
        bigramDic = BigramDict()
        MMScore = 0.0
        RMMScore = 0.0
        MM = MinMatch()
        RMM = ReverseMinMatch()
    }

    public init(newDictPath: String, newBigramDictPath: String) {
        dict = Dict(newDictPath)
        dictPath = newDictPath
        bigramDictPath = newBigramDictPath
        bigramDic = BigramDict(newBigramDictPath)
        MMScore = 0.0
        RMMScore = 0.0
        MM = MinMatch(newDictPath)
        RMM = ReverseMinMatch(newDictPath)
    }

    func setMMScore(MMScore: Float64) {
        this.MMScore = MMScore
    }

    func setRMMScore(RMMScore: Float64) {
        this.RMMScore = RMMScore
    }

    func loadDict() {
        dict.load()
        bigramDic.load()
    }

    func get(text: String): ArrayList<String> {
        var tmp = text.trimLeft(" ")
        tmp = tmp.trimRight(" ")
        MM.setDict(dict)
        let mmResult = MM.get(tmp)
        RMM.setDict(dict)
        let rmmResult = RMM.get(tmp)
        var i = 0
        while (i < mmResult.size - 1) {
            var key = (mmResult.get(i) ?? "none") + ":" + (mmResult.get(i + 1) ?? "none")
            if (bigramDic.records.contains(key)) {
                let val = bigramDic.records.get(key)
                let score = Float64(val ?? 0) / Float64(bigramDic.maxF)
                setMMScore(MMScore + score)
            }
            i++
        }
        i = 0
        while (i < rmmResult.size - 1) {
            let key = (rmmResult.get(i) ?? "none") + ":" + (rmmResult.get(i + 1) ?? "none")
            if (bigramDic.records.contains(key)) {
                let val = bigramDic.records.get(key)
                let score = Float64(val ?? 0) / Float64(bigramDic.maxF)
                setRMMScore(RMMScore + score)
            }
            i++
        }
        if (MMScore >= RMMScore) {
            return mmResult
        } else {
            return rmmResult
        }
    }

    func getFrequency(text: String): HashMap<String, Int64> {
        return getFrequency(get(text))
    }
}
