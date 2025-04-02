package tokensplit.test

import std.collection.*
import std.fs.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testBiDirectionalMaxMatch_Get_With_MixtureText() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
            let bigramFile = File(bigramDictPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let biDirectionalMaxMatch = BiDirectionalMaxMatch(dictZhPath, bigramDictPath)
        biDirectionalMaxMatch.loadDict()
        let expectedResult = "tokensplit4cj/是/一款/基于/字典/和/Bigram/模型/纯/cangjie/语言/编写/的/分词器/，/支持/7/种/分词/算法/。/支持/stopToken/过滤/和/自定义/word/过滤/功能/。"
        let result = biDirectionalMaxMatch.get(mixtureText)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == expectedResult), true)
        break
    }
}

@Test
func testBiDirectionalMaxMatch_Get_enabledFilterStopToken() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
            let bigramFile = File(bigramDictPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let biDirectionalMaxMatch = BiDirectionalMaxMatch(dictZhPath, bigramDictPath)
        biDirectionalMaxMatch.loadDict()
        let expectedResult = "tokensplit4cj/一款/字典/Bigram/模型/cangjie/语言/编写/分词器/支持/7/种/分词/算法/支持/stopToken/过滤/自定义/word/过滤/功能"
        let stopTokens = StopTokens()
        stopTokens.load(stopTokensDictPath)
        biDirectionalMaxMatch.MM.setEnabledFilterStopToken(true)
        biDirectionalMaxMatch.MM.setstopTokens(stopTokens)
        biDirectionalMaxMatch.RMM.setEnabledFilterStopToken(true)
        biDirectionalMaxMatch.RMM.setstopTokens(stopTokens)
        let result = biDirectionalMaxMatch.get(mixtureText)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == expectedResult), true)
        break
    }
}

@Test
func testBiDirectionalMaxMatch_Get() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
            let bigramFile = File(bigramDictPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let biDirectionalMaxMatch = BiDirectionalMaxMatch(dictZhPath, bigramDictPath)
        biDirectionalMaxMatch.loadDict()
        let expectedResult = "这/几块/地/面积/还/真/不小"
        let result = biDirectionalMaxMatch.get(textForBiDirectionalMatch)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == expectedResult), true)
        break
    }
}

@Test
func testBiDirectionalMaxMatch_GetFrequency() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
            let bigramFile = File(bigramDictPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let biDirectionalMaxMatch = BiDirectionalMaxMatch(dictZhPath, bigramDictPath)
        biDirectionalMaxMatch.loadDict()
        let expectedMap = getFrequency(ArrayList<String>("这/几块/地/面积/还/真/不小".split("/", removeEmpty: false)))
        let reality = biDirectionalMaxMatch.getFrequency(textForBiDirectionalMatch)
        @Expect((reality == expectedMap), true)
        break
    }
}
