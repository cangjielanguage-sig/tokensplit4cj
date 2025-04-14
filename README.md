<div align="center">
<h1>tokensplit4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v1.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.53.18-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-93.9%25-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
</p>

## 介绍
<p>
tokensplit4cj 基于字典、Bigram 语言模型以及 Hash Trie 树实现中文分词，支持多种分词算法，提供高效、准确的中文文本分词功能。
</p>
项目参考自：

- [gotokenizer](https://github.com/xujiajun/gotokenizer)
- [golang-segment](https://github.com/cplusgo/golang-segment)

### 项目特性

- 支持基于字典的多种分词算法，包括最大匹配、最小匹配、反向最大匹配、反向最小匹配
- 支持基于 Bigram 语言模型的多种分词算法，包括双向最大匹配、双向最小匹配
- 支持基于 Hash Trie 树结构的分词算法
- 支持使用停用词和自定义词汇过滤器，允许用户过滤常见的无意义或特定词汇
- 可用于自然语言处理、文本分析等多个领域
- 处理效率高，可以快速响应大规模文本数据



### 项目计划

1. 2025 年 4 月发布 1.0.0 版本。
2. 对项目进行后续维护。

## 项目架构

- [doc](doc) 文档目录，用于存放接口文档
- [src](src) 源码目录，用于存放源代码
- [src/test](src/test) 测试目录，用于存放测试用例

### 源码目录

```shell
.          
├── doc                                                 # 文档目录
│   └── feature_api.md                                  # 特性接口文档
├── src                                                 # 源码目录
│   └── bidirectional_maximum_matching.cj               # 双向最大匹配算法
│   └── bidirectional_minimum_matching.cj               # 双向最小匹配算法
│   └── bigram_dict.cj                                  # Bigram字典定义
│   └── dict.cj                                         # 基本字典定义
│   └── maximum_matching.cj                             # 最大匹配算法
│   └── minimum_matching.cj                             # 最小匹配算法
│   └── num_letter_wordfilter.cj                        # 词汇过滤器
│   └── reverse_maximum_matching.cj                     # 反向最大匹配算法
│   └── reverse_minimum_matching.cj                     # 反向最小匹配算法
│   └── stop_tokens.cj                                  # 停用词字典定义
│   └── tokenizer.cj                                    # 分词接口
│   └── trie_tree.cj                                    # HashTrie树定义
│   └── trietree_matching.cj                            # HashTrie分词算法
│   └── utils.cj                                        # 相关配置函数
│   └── wordfilter.cj                                   # 词汇过滤器接口
│   └── test                                            # 测试代码目录
│       └── bidirectional_maximum_matching_test.cj
│       └── bidirectional_minimum_matching_test.cj     
│       └── common_test.cj
│       └── maximum_matching_test.cj   
│       └── minimum_matching_test.cj
│       └── num_letter_wordfilter_test.cj   
│       └── reverse_maximum_matching_test.cj 
│       └── reverse_minimum_matching_test.cj    
│       └── stop_tokens_test.cj 
│       └── trietree_matching_test.cj 
│       └── utils_test.cj     
├── CHANGELOG.md                                        # 变更日志
├── cjpm.toml                                           # 项目配置文件
├── README.md                                           # 项目介绍
└── LICENSE                                             # 许可证
```

### 接口说明

主要类和函数接口说明，详见 [API](./doc/feature_api.md)


## 使用说明
### 依赖引入

```shell
[dependencies]
  tokensplit = { git = "https://gitcode.com/m0_74185544/tokensplit4cj.git" }
```

### 编译构建

描述具体的编译过程：

```shell
cjpm update
cjpm build
```
调用三方库方法前需要设置runtime（运行时）环境变量防止内存溢出：

```shell
在 Linux shell 与 macOS shell 中，设置环境变量：
$ export cjHeapSize=1GB
在 Windows cmd 中，设置环境变量：
> set cjHeapSize=1GB
```

### 功能示例
#### 最大匹配功能（不使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let text = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持7种分词算法。支持stopToken过滤和自定义word过滤功能。"

    let maxMatch = MaxMatch(dictZhPath)
    maxMatch.loadDict()
    let wordsArray = maxMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
tokensplit4cj/是/一款/基于/字典/和/Bigram/模型/纯/cangjie/语言/编写/的/分词器/，/支持/7/种/分词/算法/。/支持/stopToken/过滤/和/自定义/word/过滤/功能/。
```

#### 最大匹配功能（使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let stopTokensDictPath = getDictPath("stop_tokens.txt", module: "tokensplit")
    let text = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持7种分词算法。支持stopToken过滤和自定义word过滤功能。"

    let maxMatch = MaxMatch(dictZhPath)
    maxMatch.loadDict()
    maxMatch.setEnabledFilterStopToken(true)
    maxMatch.setStopTokens(StopTokens())
    maxMatch.getStopTokens().load(stopTokensDictPath)
    let wordsArray = maxMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
tokensplit4cj/一款/字典/Bigram/模型/cangjie/语言/编写/分词器/支持/7/种/分词/算法/支持/stopToken/过滤/自定义/word/过滤/功能
```

#### 最小匹配功能（不使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let text = "中华人民共和国万岁万岁万万岁"

    let minMatch = MinMatch(dictZhPath)
    minMatch.loadDict()
    let wordsArray = minMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
中华/人民/共和/国/万岁/万岁/万万/岁
```

#### 反向最大匹配功能（不使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let text = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持7种分词算法。支持stopToken过滤和自定义word过滤功能。"

    let reverseMaxMatch = ReverseMaxMatch(dictZhPath)
    reverseMaxMatch.loadDict()
    let wordsArray = reverseMaxMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
t/okensplit4cj/是/一款/基于/字典/和/Bigram/模型/纯/cangjie/语言/编写/的/分词器/，/支持/7/种/分词/算法/。/支持/stopToken/过滤/和/自定义/word/过滤/功能/。
```

#### 反向最大匹配功能（使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let stopTokensDictPath = getDictPath("stop_tokens.txt", module: "tokensplit")
    let text = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持7种分词算法。支持stopToken过滤和自定义word过滤功能。"

    let reverseMaxMatch = ReverseMaxMatch(dictZhPath)
    reverseMaxMatch.loadDict()
    reverseMaxMatch.setEnabledFilterStopToken(true)
    reverseMaxMatch.setstopTokens(StopTokens())
    reverseMaxMatch.getstopTokens().load(stopTokensDictPath)
    let wordsArray = reverseMaxMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
t/okensplit4cj/一款/字典/Bigram/模型/cangjie/语言/编写/分词器/支持/7/种/分词/算法/支持/stopToken/过滤/自定义/word/过滤/功能
```

#### 反向最小匹配功能（不使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let text = "中华人民共和国万岁万岁万万岁"

    let reverseMinMatch = ReverseMinMatch(dictZhPath)
    reverseMinMatch.loadDict()
    let wordsArray = reverseMinMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
中华/人民/共和国/万岁/万岁/万/万岁
```

#### 双向最大匹配功能（不使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let bigramDictPath = getDictPath("bigram.txt", module: "tokensplit")
    let text = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持7种分词算法。支持stopToken过滤和自定义word过滤功能。"

    let biDirectionalMaxMatch = BiDirectionalMaxMatch(dictZhPath, bigramDictPath)
    biDirectionalMaxMatch.loadDict()
    let wordsArray = biDirectionalMaxMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
tokensplit4cj/是/一款/基于/字典/和/Bigram/模型/纯/cangjie/语言/编写/的/分词器/，/支持/7/种/分词/算法/。/支持/stopToken/过滤/和/自定义/word/过滤/功能/。
```

#### 双向最大匹配功能（使用停用词）

```cangjie 
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let bigramDictPath = getDictPath("bigram.txt", module: "tokensplit")
    let stopTokensDictPath = getDictPath("stop_tokens.txt", module: "tokensplit")
    let text = "tokensplit4cj是一款基于字典和Bigram模型纯cangjie语言编写的分词器，支持7种分词算法。支持stopToken过滤和自定义word过滤功能。"

    let biDirectionalMaxMatch = BiDirectionalMaxMatch(dictZhPath, bigramDictPath)
    biDirectionalMaxMatch.loadDict()
    let stopTokens = StopTokens()
    stopTokens.load(stopTokensDictPath)
    biDirectionalMaxMatch.getMM().setEnabledFilterStopToken(true)
    biDirectionalMaxMatch.getMM().setStopTokens(stopTokens)
    biDirectionalMaxMatch.getRMM().setEnabledFilterStopToken(true)
    biDirectionalMaxMatch.getRMM().setstopTokens(stopTokens)
    let wordsArray = biDirectionalMaxMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
tokensplit4cj/一款/字典/Bigram/模型/cangjie/语言/编写/分词器/支持/7/种/分词/算法/支持/stopToken/过滤/自定义/word/过滤/功能
```

#### 双向最小匹配功能（不使用停用词）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let bigramDictPath = getDictPath("bigram.txt", module: "tokensplit")
    let text = "这几块地面积还真不小"

    let biDirectionalMinMatch = BiDirectionalMinMatch(dictZhPath, bigramDictPath)
    biDirectionalMinMatch.loadDict()
    let wordsArray = biDirectionalMinMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
这几/块/地/面积/还/真/不小
```

#### HashTrie分词功能（不使用停用词/纯中文文本）

```cangjie
import tokensplit.*

main() {
    let dictZhPath = getDictPath("dict.txt", module: "tokensplit")
    let text = "中华人民共和国万岁万岁万万岁"

    let trieTreeMatch = TrieTreeMatch(dictZhPath)
    trieTreeMatch.loadDict()
    let wordsArray = trieTreeMatch.get(text)
    let result = String.join(Array<String>(wordsArray), delimiter: "/")
    println(result)
}
```

执行结果如下：

```shell
中华人民共和国/万岁/万岁/万万岁
```

## 约束与限制
在下述版本验证通过：
```shell
Cangjie Version: 0.53.18
```

## 开源协议
[MIT License](LICENSE)

## 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@m0_74185544](https://gitcode.com/m0_74185544)

This project is supervised by [@zhangyin_gitcode](https://gitcode.com/zhangyin_gitcode) (HUAWEI Developer Advocate).

![](https://raw.gitcode.com/SIGCANGJIE/homepage/attachment/uploads/9b648c07-efc2-4eb3-b02f-eab18c77beea/devadvocate.png)