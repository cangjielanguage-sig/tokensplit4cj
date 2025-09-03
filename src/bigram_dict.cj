package tokensplit

import std.collection.*
import std.convert.*
import std.fs.*
import std.io.*

// BigramDict records dictPath and bigram records
public class BigramDict {
    let dictPath: String
    var isLoaded: Bool
    var maxF: Int64
    let records: HashMap<String, Int64>

    public init(newDictPath: String) {
        dictPath = newDictPath
        isLoaded = false
        maxF = 0
        records = HashMap<String, Int64>()
    }

    func setMaxF(newMaxF: Int64) {
        maxF = newMaxF
    }

    func setIsLoaded(newIsLoaded: Bool) {
        isLoaded = newIsLoaded
    }

    // load() returns Bigram Dict records
    func load() {
        if (isLoaded) {
            throw Exception("The BigramDict has already been loaded!")
        } else if (!exists(dictPath)) {
            throw Exception("The BigramDict doesn't exist!")
        }
        try (file = File(dictPath, OpenMode.Read), sr = StringReader(file)) {
            while (true) {
                let a = sr.readln()
                if (a.isNone()) {
                    break
                } else {
                    let res: Array<String> = (a ?? "none").split(" ")
                    let fi = Int64.parse(res[1])
                    let strKey: String = res[0]
                    records[strKey] = fi
                    if (maxF < fi) {
                        setMaxF(fi)
                    }
                }
            }
            file.close()
            setIsLoaded(true)
        } catch (e: Exception) {
            throw Exception("There is something wrong with opening the BigramDict!")
        }
    }
}
