package tokensplit.test

import std.collection.*
import std.fs.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testReverseMinMatch_Get() {
    let reverseMinMatch = ReverseMinMatch(dictZhPath)
    reverseMinMatch.loadDict()
    let expectedResult = "中华/人民/共和国/万岁/万岁/万/万岁"
    let result = reverseMinMatch.get(zhText)
    let reality = String.join(Array<String>(result), delimiter: "/")
    @Expect((reality == expectedResult), true)
}

@Test
func testReverseMinMatch_GetFrequency() {
    let reverseMinMatch = ReverseMinMatch(dictZhPath)
    reverseMinMatch.loadDict()
    let expectedMap = getFrequency(
        ArrayList<String>("中华/人民/共和国/万岁/万岁/万/万岁".split("/", removeEmpty: false)))
    let reality = reverseMinMatch.getFrequency(zhText)
    @Expect((reality == expectedMap), true)
}
