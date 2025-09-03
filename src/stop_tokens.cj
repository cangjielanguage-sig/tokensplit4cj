package tokensplit

import std.collection.*
import std.fs.*
import std.io.*

// StopTokens records paths and records
public class StopTokens {
    let path: String
    let records: HashMap<String, Bool>
    var isLoaded: Bool

    public StopTokens() {
        path = ""
        records = HashMap<String, Bool>()
        isLoaded = false
    }

    func setIsLoaded(newIsLoaded: Bool) {
        isLoaded = newIsLoaded
    }

    // load() that loads StopToken dict
    public func load(filePath: String) {
        if (isLoaded) {
            throw Exception("The StopTokens has already been loaded!")
        } else if (!exists(filePath)) {
            throw Exception("The StopTokens doesn't exist!")
        }

        try (file = File(filePath, OpenMode.Read), sr = StringReader(file)) {
            while (true) {
                let a = sr.readln()
                if (a.isNone()) {
                    break
                } else {
                    records[(a ?? "none")] = true
                }
            }
            records[" "] = true
            file.close()
            setIsLoaded(true)
        } catch (e: Exception) {
            throw Exception("There is something wrong with opening the StopTokenDict!")
        }
    }

    // isStopToken() returns if token is a token
    public func isStopToken(token: String): Bool {
        if (records.contains(token) && records[token]) {
            return true
        } else {
            return false
        }
    }
}
