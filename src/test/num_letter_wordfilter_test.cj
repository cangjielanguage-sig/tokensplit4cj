package tokensplit.test

import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

@Test
func filterTest() {
    let nlwf = NumAndLetterWordFilter()
    let testText1 = "今天"
    @Expect(nlwf.filter(testText1), false)
    let testText2 = " "
    @Expect(nlwf.filter(testText2), false)
    let testText3 = "\r"
    @Expect(nlwf.filter(testText3), false)
    let testText4 = ","
    @Expect(nlwf.filter(testText4), false)
    let testText5 = "today"
    @Expect(nlwf.filter(testText5), true)
}
