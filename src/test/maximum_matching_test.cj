package tokensplit.test

import std.collection.*
import std.sync.*
import std.time.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testMaxMatch_Get_With_mixtureText() {
    let maxMatch = MaxMatch(dictZhPath)
    maxMatch.loadDict()
    let expectedResult = "tokensplit4cj/是/一款/基于/字典/和/Bigram/模型/纯/cangjie/语言/编写/的/分词器/，/支持/6/种/分词/算法/。/支持/stopToken/过滤/和/自定义/word/过滤/功能/。"
    let result = maxMatch.get(mixtureText)
    let reality = String.join(Array<String>(result), delimiter: "/")
    @Expect((reality == expectedResult), true)
}

@Test
func testMaxMatch_Get_enabledStopToken() {
    let maxMatch = MaxMatch(dictZhPath)
    maxMatch.loadDict()
    let expectedResult = "tokensplit4cj/一款/字典/Bigram/模型/cangjie/语言/编写/分词器/支持/6/种/分词/算法/支持/stopToken/过滤/自定义/word/过滤/功能"
    maxMatch.setEnabledFilterStopToken(true)
    maxMatch.setstopTokens(StopTokens())
    maxMatch.stopTokens.load(stopTokensDictPath)
    let result = maxMatch.get(mixtureText)
    let reality = String.join(Array<String>(result), delimiter: "/")
    @Expect((reality == expectedResult), true)
}

@Test
func testMaxMatch_Get() {
    let maxMatch = MaxMatch(dictZhPath)
    maxMatch.loadDict()
    let expectedResult = "中华人民共和国/万岁/万岁/万万岁"
    let result = maxMatch.get(zhText)
    let reality = String.join(Array<String>(result), delimiter: "/")
    @Expect((reality == expectedResult), true)
}

@Test
func testMaxMatch_GetFrequency() {
    let maxMatch = MaxMatch(dictZhPath)
    maxMatch.loadDict()
    let expectedMap = getFrequency(ArrayList<String>("中华人民共和国/万岁/万岁/万万岁".split("/", removeEmpty: false)))
    let reality = maxMatch.getFrequency(zhText)
    @Expect((reality == expectedMap), true)
}
