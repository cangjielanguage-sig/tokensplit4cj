package tokensplit.test

import std.collection.*
import std.fs.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

let testText1 = ArrayList<String>(["cj", "for", "tokenizer", "a", "is", "tokensplit4cj"])
let testText2 = ArrayList<String>(["apple", "banana", "apple", "cherry", "banana", "banana"])

@Test
func testReverse() {
    let expectedText = "tokensplit4cj is a tokenizer for cj"
    let testTextArrayList = reverse(testText1)
    let testTextArray = Array<String>(testTextArrayList.size, item: "")
    var i = 0
    for (v in testTextArrayList) {
        testTextArray[i] = v
        i++
    }
    let reality = String.join(testTextArray, delimiter: " ")
    @Expect((reality == expectedText), true)
}

@Test
func testGetFrequency() {
    let expectedResult = HashMap<String, Int64>([("apple", 2), ("banana", 3), ("cherry", 1)])
    let reality = getFrequency(testText2)
    @Expect(expectedResult, reality)
}
