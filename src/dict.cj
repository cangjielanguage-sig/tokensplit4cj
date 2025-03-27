package tokensplit

import std.collection.*
import std.convert.*
import std.fs.*
import std.io.*

// DefaultMinTokenLen is default minimum tokenLen
let DefaultMinTokenLen = 2

// DictRecord records dict meta info
class DictRecord {
    let TF: String
    let Token: String
    let POS: String //part of speech

    public DictRecord(newTF: String, newToken: String, newPOS: String) {
        TF = newTF
        Token = newToken
        POS = newPOS
    }
}

// Dict records Records and DictPath etc.
class Dict {
    let records: HashMap<String, DictRecord>
    let minTokenLen: Int64
    let dictPath: String
    var maxLen: Int64
    var isLoaded: Bool

    public init() {
        records = HashMap<String, DictRecord>()
        dictPath = ""
        minTokenLen = DefaultMinTokenLen
        isLoaded = false
        maxLen = 0
    }

    public init(newDictPath: String) {
        records = HashMap<String, DictRecord>()
        dictPath = newDictPath
        minTokenLen = DefaultMinTokenLen
        isLoaded = false
        maxLen = 0
    }

    func setMaxLen(newMaxLen: Int64) {
        maxLen = newMaxLen
    }

    func setIsLoaded(newIsLoaded: Bool) {
        isLoaded = newIsLoaded
    }

    // load() that loads Dict
    func load() {
        if (isLoaded) {
            throw Exception("The Dict has already been loaded!")
        } else if (!File.exists(dictPath)) {
            throw Exception("The Dict doesn't exist!")
        }
        var i = 0
        try (file = File.openRead(dictPath), sr = StringReader(file)) {
            while (true) {
                let a = sr.readln()
                if (a.isNone()) {
                    break
                } else {
                    let res: Array<String> = (a ?? "none").split(" ")
                    var tf: String = ""
                    var pos: String = ""
                    let token: String = res[0]
                    if (res.size > 1) {
                        tf = res[1]
                        pos = res[2]
                    }
                    let currLen = token.toRuneArray().size
                    if (currLen > maxLen) {
                        setMaxLen(currLen)
                    }
                    if (currLen >= minTokenLen) {
                        records[token] = DictRecord(tf, "", pos)
                    }
                }
                i++
            }
            sr.close()
            file.close()
            setIsLoaded(true)
        } catch (e: Exception) {
            throw Exception("There is something wrong with opening the Dict!")
        }
    }
}
