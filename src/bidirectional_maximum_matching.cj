package tokensplit

import std.collection.*

public class BiDirectionalMaxMatch {
    let dict: Dict
    let dictPath: String
    let bigramDictPath: String
    let bigramDic: BigramDict
    var MMScore: Float64
    var RMMScore: Float64
    let MM: MaxMatch
    let RMM: ReverseMaxMatch

    public init(newDictPath: String, newBigramDictPath: String) {
        dict = Dict(newDictPath)
        dictPath = newDictPath
        bigramDictPath = newBigramDictPath
        bigramDic = BigramDict(newBigramDictPath)
        MMScore = 0.0
        RMMScore = 0.0
        MM = MaxMatch(newDictPath)
        RMM = ReverseMaxMatch(newDictPath)
    }

    public func getMM(): MaxMatch {
        return MM
    }

    public func getRMM(): ReverseMaxMatch {
        return RMM
    }

    func setMMScore(newMMScore: Float64) {
        MMScore = newMMScore
    }

    func setRMMScore(newRMMScore: Float64) {
        RMMScore = newRMMScore
    }

    public func loadDict() {
        dict.load()
        bigramDic.load()
    }

    public func get(text: String): ArrayList<String> {
        var tmp = text.trimLeft(" ")
        tmp = tmp.trimRight(" ")
        MM.setDict(dict)
        let fmmResult = MM.get(text)
        RMM.setDict(dict)
        let bmmResult = RMM.get(text)
        var i = 0
        while (i < fmmResult.size - 1) {
            let key = (fmmResult.get(i) ?? "none") + ":" + (fmmResult.get(i + 1) ?? "none")
            if (bigramDic.records.contains(key)) {
                let val = bigramDic.records.get(key)
                let score = Float64((val ?? 0)) / Float64(bigramDic.maxF)
                setMMScore(MMScore + score)
            }
            i++
        }
        i = 0
        while (i < bmmResult.size - 1) {
            let key = (bmmResult.get(i) ?? "none") + ":" + (bmmResult.get(i + 1) ?? "none")
            if (bigramDic.records.contains(key)) {
                let val = bigramDic.records.get(key)
                let score = Float64((val ?? 0)) / Float64(bigramDic.maxF)
                setRMMScore(RMMScore + score)
            }
            i++
        }
        if (MMScore >= RMMScore) {
            return fmmResult
        } else {
            return bmmResult
        }
    }

    public func getFrequency(text: String): HashMap<String, Int64> {
        return getFrequency(get(text))
    }
}
