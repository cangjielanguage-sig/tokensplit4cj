package tokensplit

import std.collection.*

// Tokenizer defines interface of Tokenizer
interface Tokenizer {
    func getFrequency(text: String): HashMap<String, Int64>
    func get(text: String): ArrayList<String>
    func loadDict(): Unit
}
