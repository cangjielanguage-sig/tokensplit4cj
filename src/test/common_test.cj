package tokensplit.test

import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

let zhText = "中华人民共和国万岁万岁万万岁"
let mixtureText = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持6种分词算法。支持stopToken过滤和自定义word过滤功能。"
let textForBiDirectionalMatch = "这几块地面积还真不小"
let dictZhPath = "data\\zh\\dict.txt"
let bigramDictPath = "data\\zh\\bigram.txt"
let stopTokensDictPath = "data\\zh\\stop_tokens.txt"
