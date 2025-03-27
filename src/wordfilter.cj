package tokensplit

// WordFilter defines defines interface of WordFilter
interface WordFilter {
    func filter(text: String): Bool
}
