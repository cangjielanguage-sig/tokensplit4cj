package tokensplit

import std.collection.*
import std.convert.*
import std.fs.*
import std.io.*

// TrieNode represents a node in the TrieTree, recording meta info
class TrieNode {
    let value: UInt32
    let children: HashMap<UInt32, TrieNode>
    var frequency: Int32

    public init() {
        value = 0
        children = HashMap<UInt32, TrieNode>()
        frequency = 0
    }

    public init(newValue: UInt32) {
        value = newValue
        children = HashMap<UInt32, TrieNode>()
        frequency = 0
    }

    func setFrequency(newFrequency: Int32) {
        frequency = newFrequency
    }

    func addFrequency() {
        setFrequency(frequency + 1)
    }

    // addChild() adds a child node to the current TrieNode
    func addChild(newValue: UInt32): TrieNode {
        if (children.contains(newValue)) {
            return children[newValue]
        } else {
            let node = TrieNode(newValue)
            children.put(newValue, node)
            return node
        }
    }

    func getChild(newValue: UInt32): ?TrieNode {
        return children.get(newValue)
    }
}

// TrieTree represents a Trie data structure for storing and retrieving words from a dictionary
class TrieTree {
    let dictPath: String
    var isLoaded: Bool
    let root: HashMap<UInt32, TrieNode>

    public init() {
        dictPath = ""
        isLoaded = false
        root = HashMap<UInt32, TrieNode>()
    }

    public init(newDictPath: String) {
        dictPath = newDictPath
        isLoaded = false
        root = HashMap<UInt32, TrieNode>()
    }

    func setIsLoaded(newIsLoaded: Bool) {
        isLoaded = newIsLoaded
    }

    // getRoot() retrieves or creates a root node for a given character value
    func getRoot(newValue: UInt32): TrieNode {
        if (root.contains(newValue)) {
            return root[newValue]
        } else {
            let node = TrieNode(newValue)
            root.put(newValue, node)
            return node
        }
    }

    // insert() inserts a word into the TrieTree
    func insert(word: String) {
        let words = word.split(" ", removeEmpty: false)
        let runes = (words.get(0) ?? "none").toRuneArray()
        let stopIdx = runes.size - 1
        var current = runes[0]
        var root = getRoot(UInt32(current))
        var i = 1
        while (i <= stopIdx) {
            current = runes[i]
            let seg = root.addChild(UInt32(current))
            root = seg
            i++
        }
        root.addFrequency()
    }

    // load() that loads Dict
    func load() {
        println(dictPath)
        if (isLoaded) {
            throw Exception("The Dict has already been loaded!")
        } else if (!File.exists(dictPath)) {
            throw Exception("The Dict doesn't exist!")
        }

        try (file = File.openRead(dictPath), sr = StringReader(file)) {
            while (true) {
                let a = sr.readln()
                if (a.isNone()) {
                    break
                } else {
                    insert(a ?? "none")
                }
            }
            sr.close()
            file.close()
            setIsLoaded(true)
        } catch (e: Exception) {
            throw Exception("There is something wrong with opening the Dict!")
        }
    }
}
