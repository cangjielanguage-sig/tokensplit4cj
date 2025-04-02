package tokensplit.test

import std.collection.*
import std.fs.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testBiDirectionalMinMatch_Get() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
            let bigramFile = File(bigramDictPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let biDirectionalMinMatch = BiDirectionalMinMatch(dictZhPath, bigramDictPath)
        biDirectionalMinMatch.loadDict()
        let result = biDirectionalMinMatch.get(textForBiDirectionalMatch)
        let reality = String.join(Array<String>(result), delimiter: "/")
        @Expect((reality == "这几/块/地/面积/还/真/不小"), true)
        break
    }
}

@Test
func testBiDirectionalMinMatch_GetFrequency() {
    while (true) {
        try {
            let dictFile = File(dictZhPath, OpenOption.Open(true, false))
            let bigramFile = File(bigramDictPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let biDirectionalMinMatch = BiDirectionalMinMatch(dictZhPath, bigramDictPath)
        biDirectionalMinMatch.loadDict()
        let expectedMap = getFrequency(ArrayList<String>("这几/块/地/面积/还/真/不小".split("/", removeEmpty: false)))
        let reality = biDirectionalMinMatch.getFrequency(textForBiDirectionalMatch)
        @Expect((reality == expectedMap), true)
        break
    }
}
