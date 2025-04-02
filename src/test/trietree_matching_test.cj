package tokensplit.test

import std.collection.*
import std.fs.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testHashTireTree_With_zhText() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let trieTreeMatch = TrieTreeMatch(dictZhPath)
        trieTreeMatch.loadDict()
        let expectedResult = "中华人民共和国/万岁/万岁/万万岁"
        let result = trieTreeMatch.get(zhText)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == expectedResult), true)
        break
    }
}

@Test
func testHashTireTree_GetFrequency() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let trieTreeMatch = TrieTreeMatch(dictZhPath)
        trieTreeMatch.loadDict()
        let expectedMap = getFrequency(
            ArrayList<String>("中华人民共和国/万岁/万岁/万万岁".split("/", removeEmpty: false)))
        let reality = trieTreeMatch.getFrequency(zhText)
        @Expect((reality == expectedMap), true)
        break
    }
}
