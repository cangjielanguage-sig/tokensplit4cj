package tokensplit.test

import std.collection.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testHashTireTree_With_zhText() {
    let trieTreeMatch = TrieTreeMatch(dictZhPath)
    println(trieTreeMatch.dictPath)
    trieTreeMatch.loadDict()
    let expectedResult = "中华人民共和国/万岁/万岁/万万岁"
    let result = trieTreeMatch.get(zhText)
    let reality = String.join(Array<String>(result), delimiter: "/")
    @Expect((reality == expectedResult), true)
}

@Test
func testHashTireTree_GetFrequency() {
    let trieTreeMatch = TrieTreeMatch(dictZhPath)
    trieTreeMatch.loadDict()
    let expectedMap = getFrequency(ArrayList<String>("中华人民共和国/万岁/万岁/万万岁".split("/", removeEmpty: false)))
    let reality = trieTreeMatch.getFrequency(zhText)
    @Expect((reality == expectedMap), true)
}

@Test
func testHashTireTree_With_Text() {
    let trieTreeMatch = TrieTreeMatch(dictZhPath)
    trieTreeMatch.loadDict()
    let expectedResult = "支持/过滤/和/自定义/过滤/功能"
    let result = trieTreeMatch.get("支持过滤和自定义过滤功能")
    let reality = String.join(Array<String>(result), delimiter: "/")
    @Expect((reality == expectedResult), true)
}
