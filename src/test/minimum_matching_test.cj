package tokensplit.test

import std.collection.*
import std.sync.*
import std.time.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testMinMatch_Get() {
    let minMatch = MinMatch(dictZhPath)
    minMatch.loadDict()
    let expectedResult = "中华/人民/共和/国/万岁/万岁/万万/岁"
    let result = minMatch.get(zhText)
    let reality = String.join(Array<String>(result), delimiter: "/")
    @Expect((reality == expectedResult), true)
}

@Test
func testMinMatch_GetFrequency() {
    let minMatch = MinMatch(dictZhPath)
    minMatch.loadDict()
    let expectedMap = getFrequency(ArrayList<String>("中华/人民/共和/国/万岁/万岁/万万/岁".split("/", removeEmpty: false)))
    let reality = minMatch.getFrequency(zhText)
    @Expect((reality == expectedMap), true)
}
