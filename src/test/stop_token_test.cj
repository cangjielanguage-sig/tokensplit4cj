package tokensplit.test

import std.fs.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func testStopTokens_IsStopToken() {
    while (true) {
        try {
            let stopTokensDictFile = File(stopTokensDictPath, OpenOption.Open(true, false))
        } catch (_: FSException) {
            break
        }
        let stopTokens = StopTokens()
        stopTokens.load(stopTokensDictPath)

        let testNotToken = "xxx"
        @Expect(stopTokens.isStopToken(testNotToken), false)

        var testIsToken = "."
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = " "
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = "。"
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = "【"
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = "】"
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = "["
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = "]"
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = ","
        @Expect(stopTokens.isStopToken(testIsToken), true)
        testIsToken = "的"
        @Expect(stopTokens.isStopToken(testIsToken), true)
        break
    }
}
