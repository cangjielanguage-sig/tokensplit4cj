# tokensplit4cj

## 介绍
tokensplit4cj 基于字典、Bigram 语言模型以及 Hash Trie 树实现中文分词，支持多种分词算法，提供高效、准确的中文文本分词功能。

## 1. 主要类型说明
### 1.1 Dict 类

该类用于表示词典，存储词典记录并管理词典路径、加载状态等信息。

- **类名**：`Dict`
- **定义位置**：`tokensplit` 包中
- **成员变量**：
    - `records`：存储词典记录的哈希表，键为词汇，值为对应的 DictRecord 对象，例如存储词汇“推送”的相关记录。
    - `minTokenLen`：词典中词汇的最小长度，默认为2，用于过滤较短词汇。
    - `dictPath`：词典文件的路径，如getDictPath(Path("data").join("zh").join("dict.txt").toString())。
    - `maxLen`：词典中词汇的最大长度，动态更新，初始为0。
    - `isLoaded`：表示词典是否已加载，加载后为true，初始为false。

### 1.2 DictRecord 类

该类用于表示词典中的单条记录，存储词汇及其相关属性信息。

- **类名**：`DictRecord`
- **定义位置**：`tokensplit` 包中
- **成员变量**：
    - `TF`：词频信息，记录词汇在语料中的出现频率，例如“推送”的词频为“1070”。
    - `Token`：词汇本身，如“推送”。
    - `POS`：词性标注，表示词汇的词性，例如“推送”的词性为“v”（动词）。

### 1.3 BigramDict 类

该类用于表示词典中的单条记录，存储词汇及其相关属性信息。

- **类名**：`BigramDict`
- **定义位置**：`tokensplit` 包中
- **成员变量**：
    - `dictPath`：Bigram 词典文件的路径，例如getDictPath(Path("data").join("zh").join("bigram.txt").toString())。
    - `isLoaded`：表示词典是否已加载，加载后为true，初始为false。
    - `maxF`：词典中记录的最大词频值，动态更新，初始为0。
    - `records`：存储词频信息的哈希表，键为词对，值为对应的词频，例如"推送:页面" -> 2。

### 1.4 TrieNode 类

该类用于表示 Trie 树中的节点，存储节点值、子节点和频率信息。

- **类名**：`TrieNode`
- **定义位置**：`tokensplit` 包中
- **成员变量**：
    - `value`：节点的值，通常为字符的 Unicode 编码，例如字符“中”的 Unicode 编码。
    - `children`：存储子节点的哈希表，键为子节点的值，值为对应的子节点对象。
    - `frequency`：该节点的频率，表示该路径的词频，初始为0。

### 1.5 TrieTree 类

该类用于表示基于 Trie 树的数据结构，用于存储和检索词典中的词汇。

- **类名**：`TrieTree`
- **定义位置**：`tokensplit` 包中
- **成员变量**：
    - `dictPath`：词典文件的路径，例如getDictPath(Path("data").join("zh").join("bigram.txt").toString())。
    - `isLoaded`：表示词典是否已加载，加载后为true，初始为false。
    - `root`：存储 Trie 树根节点的哈希表，键为根节点的值，值为对应的根节点对象。

### 1.6 StopTokens 类

该类用于表示停用词词典，存储停用词并提供加载和查询功能。

- **类名**：`StopTokens`
- **定义位置**：`tokensplit` 包中
- **成员变量**：
    - `path`：停用词词典文件的路径，例如getDictPath(Path("data").join("zh").join("stop_tokens.txt").toString())。
    - `records`：存储停用词的哈希表，键为停用词，值为布尔值true，例如"的" -> true。
    - `isLoaded`：表示停用词词典是否已加载，加载后为true，初始为false。


## 2. 主要接口说明

### 2.1 MaxMatch、ReverseMaxMatch 类

```cangjie
/*
* 设置是否启用停止词过滤功能
* 参数newEnabledFilterStopToken-如果为 true，启用停止词过滤；如果为 false，禁用停止词过滤
* 返回值-无返回值
*/
public func setEnabledFilterStopToken(newEnabledFilterStopToken: Bool): Unit
```

```cangjie
/*
* 设置新的停止词集合
* 参数newStopTokens-新的停止词集合对象
* 返回值-无返回值
*/
public func setstopTokens(newStopTokens: StopTokens): Unit
```

```cangjie
/*
* 获取当前停止词集合
* 参数-无
* 返回值-返回当前的停止词集合对象 StopTokens
*/
public func getstopTokens(): StopTokens
```

```cangjie
/*
* 加载字典数据，字典文件必须符合 Tokenizer 接口要求
* 参数-无
* 返回值-无返回值
*/
public func loadDict(): Unit
```

```cangjie
/*
* 对输入的文本进行分词，返回分词后的结果（返回结果是正序/逆序的）
* 参数text-输入的待分词文本
* 返回值-返回分词后的词汇列表 ArrayList<String>（结果是正序/逆序的）
*/
public func get(text: String): ArrayList<String>
```

### 2.2 MinMatch、ReverseMinMatch 类

```cangjie
/*
* 加载字典数据，字典文件必须符合 Tokenizer 接口要求
* 参数-无
* 返回值-无返回值
*/
public func loadDict(): Unit
```

```cangjie
/*
* 对输入的文本进行分词，返回分词后的结果（返回结果是正序/逆序的）
* 参数text-输入的待分词文本
* 返回值-返回分词后的词汇列表 ArrayList<String>
*/
public func get(text: String): ArrayList<String>（返回结果是正序/逆序的）
```

### 2.3 BiDirectionalMaxMatch 类

```cangjie
/*
* 获取 MaxMatch 实例
* 参数-无
* 返回值-返回 MaxMatch 实例
*/
public func getMM(): MaxMatch
```

```cangjie
/*
* 获取 ReverseMaxMatch 实例
* 参数-无
* 返回值-返回 ReverseMaxMatch 实例
*/
public func getRMM(): ReverseMaxMatch
```

```cangjie
/*
* 加载字典数据，包括主字典和二元组字典
* 参数-无
* 返回值-无返回值
*/
public func loadDict(): Unit
```

```cangjie
/*
* 对输入的文本进行分词，返回最优的分词结果（基于 MaxMatch 和 ReverseMaxMatch 比较）
* 参数text-输入的待分词文本
* 返回值-返回最优的分词结果（ArrayList<String>）
*/
public func get(text: String): ArrayList<String>
```

### 2.4 BiDirectionalMinMatch 类

```cangjie
/*
* 加载字典数据，包括主字典和二元组字典
* 参数-无
* 返回值-无返回值
*/
public func loadDict(): Unit
```

```cangjie
/*
* 对输入的文本进行分词，返回最优的分词结果（基于 MinMatch 和 ReverseMinMatch 比较）
* 参数text-输入的待分词文本
* 返回值-返回最优的分词结果（ArrayList<String>）
*/
public func get(text: String): ArrayList<String>
```

### 2.5 TrieTreeMatch 类
```cangjie
/*
* 加载字典数据，字典文件必须符合 Tokenizer 接口要求
* 参数-无
* 返回值-无返回值
*/
public func loadDict(): Unit
```

```cangjie
/*
* 对输入的文本进行分词，返回分词后的结果
* 参数text-输入的待分词文本
* 返回值-返回分词后的词汇列表 ArrayList<String>
*/
public func get(text: String): ArrayList<String>
```

### 2.6 StopTokens 类

```cangjie
/*
* 加载 StopTokens 字典文件并将其存储到 records 中
* 参数filePath-文件路径，指向包含停用词的文件
* 返回值-无返回值
* 异常-若文件不存在或文件打开出错，将抛出异常
*/
public func load(filePath: String): Unit
```


### 2.7 其他接口
```cangjie
/*
* 获取字典文件的路径，如果指定了模块，则返回该模块对应的字典路径；如果未指定模块，则返回普通路径。
* 参数path-字典的相对路径
* 参数module-可选参数，模块名。如果不指定，则返回普通路径
* 返回值-返回字典文件的完整路径
* 异常-如果模块路径无法解析，将返回原始的路径
*/
public func getDictPath(path: String, module!: String = ""): String
```


