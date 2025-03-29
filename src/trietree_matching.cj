package tokensplit

import std.collection.*
import std.convert.*
import std.fs.*
import std.io.*

// TrieTree represents a Trie data structure for storing and retrieving words from a dictionary
class TrieTreeMatch {
    var trieTree: TrieTree
    let dictPath: String

    public init() {
        trieTree = TrieTree()
        dictPath = ""
    }

    public init(newDictPath: String) {
        trieTree = TrieTree()
        dictPath = newDictPath
    }

    func setTrieTree(newTrieTree: TrieTree) {
        trieTree = newTrieTree
    }

    // loadDict() loads dict that implements the Tokenizer interface
    func loadDict() {
        setTrieTree(TrieTree(dictPath))
        println("before load")
        trieTree.load()
        println("after load")
    }

    // get() returns segmentation that implements the Tokenizer interface
    func get(text: String): ArrayList<String> {
        let result = ArrayList<String>()
        let runes = text.trimLeft(" ").trimRight(" ").toRuneArray()
        var current: UInt32
        var root = Option<TrieNode>.None
        var word = ""
        var mark = 0
        var i = 0
        while (i < runes.size) {
            current = UInt32(runes[i])
            if (root.isNone()) {
                mark = i
                word += Rune(current).toString()
                if (i == runes.size - 1) {
                    result.append(word)
                }
                root = trieTree.root[current]
            } else {
                let node = (root ?? TrieNode()).getChild(current)
                if (!node.isNone()) {
                    word += Rune(current).toString()
                    if (i == runes.size - 1) {
                        result.append(word)
                    }
                } else {
                    if ((root ?? TrieNode()).frequency > 0) {
                        result.append(word)
                        i--
                        word = ""
                    } else {
                        word = runes[mark].toString()
                        if (i == runes.size - 1) {
                            result.append(word)
                        }
                        i = mark
                    }
                }
                root = node
            }
            i++
        }
        return result
    }

    // getFrequency() returns token frequency that implements the Tokenizer interface
    func getFrequency(text: String): HashMap<String, Int64> {
        return getFrequency(get(text))
    }
}
