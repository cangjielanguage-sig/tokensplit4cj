package tokensplit.test

import std.collection.*
import std.fs.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testReverseMaxMatch_Get_With_mixtureText() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let reverseMaxMatch = ReverseMaxMatch(dictZhPath)
        reverseMaxMatch.loadDict()
        let expectedResult = "t/okensplit4cj/是/一款/基于/字典/和/Bigram/模型/纯/cangjie/语言/编写/的/分词器/，/支持/7/种/分词/算法/。/支持/stopToken/过滤/和/自定义/word/过滤/功能/。"
        let result = reverseMaxMatch.get(mixtureText)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == expectedResult), true)
        break
    }
}

@Test
func testReverseMaxMatch_Get_enabledStopToken() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let reverseMaxMatch = ReverseMaxMatch(dictZhPath)
        reverseMaxMatch.loadDict()
        let expectedResult = "t/okensplit4cj/一款/字典/Bigram/模型/cangjie/语言/编写/分词器/支持/7/种/分词/算法/支持/stopToken/过滤/自定义/word/过滤/功能"
        reverseMaxMatch.setEnabledFilterStopToken(true)
        reverseMaxMatch.setstopTokens(StopTokens())
        reverseMaxMatch.stopTokens.load(stopTokensDictPath)
        let result = reverseMaxMatch.get(mixtureText)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == expectedResult), true)
        break
    }
}

@Test
func testReverseMaxMatch_Get() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let reverseMaxMatch = ReverseMaxMatch(dictZhPath)
        reverseMaxMatch.loadDict()
        let expectedResult = "中华人民共和国/万岁/万岁/万万岁"
        let result = reverseMaxMatch.get(zhText)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == expectedResult), true)
        break
    }
}

@Test
func testReverseMaxMatch_GetFrequency() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let reverseMaxMatch = ReverseMaxMatch(dictZhPath)
        reverseMaxMatch.loadDict()
        let reality = reverseMaxMatch.getFrequency(zhText)
        let expectedMap = getFrequency(
            ArrayList<String>("中华人民共和国/万岁/万岁/万万岁".split("/", removeEmpty: false)))
        @Expect((reality == expectedMap), true)
        break
    }
}
