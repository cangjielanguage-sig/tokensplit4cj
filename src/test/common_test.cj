package tokensplit.test

import std.os.*
import std.unittest.*
import std.unittest.testmacro.*
import tokensplit.*

let zhText = "中华人民共和国万岁万岁万万岁"
let mixtureText = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持6种分词算法。支持stopToken过滤和自定义word过滤功能。"
let textForBiDirectionalMatch = "这几块地面积还真不小"
let dictZhPath = currentDir().info.path.join("data").join("zh").join("dict.txt").toString()
let bigramDictPath = currentDir().info.path.join("data").join("zh").join("bigram.txt").toString()
let stopTokensDictPath = currentDir().info.path.join("data").join("zh").join("stop_tokens.txt").toString()
