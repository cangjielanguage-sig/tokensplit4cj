package tokensplit

import cangjie_toml.cangjie_toml.*
import serialization.serialization.*
import std.collection.*
import std.os.*
import std.fs.*

class CjpmLock <: Serializable<CjpmLock> {
    let version: Int64
    let requires: HashMap<String, Require>

    public init(newVersion: Int64, newRequires: HashMap<String, Require>) {
        version = 0
        requires = newRequires
    }

    public func serialize(): DataModel {
        return DataModelStruct().add(field("version", version)).add(field("requires", requires))
    }

    public static func deserialize(dm: DataModel): CjpmLock {
        let dms = match (dm) {
            case d: DataModelStruct => d
            case _ => throw Exception("this data is not DataModelStruct")
        }
        return CjpmLock(
            Int64.deserialize(dms.get("version")),
            HashMap<String, Require>.deserialize(dms.get("requires"))
        )
    }
}

class Require <: Serializable<Require> {
    let git: String
    let commitId: String

    public init(newGit: String, newCommitId: String) {
        git = newGit
        commitId = newCommitId
    }

    public func serialize(): DataModel {
        return DataModelStruct().add(field<String>("commitId", commitId)).add(field<String>("git", git))
    }

    public static func deserialize(dm: DataModel): Require {
        let dms = match (dm) {
            case d: DataModelStruct => d
            case _ => throw Exception("this data is not DataModelStruct")
        }
        return Require(
            String.deserialize(dms.get("commitId")),
            String.deserialize(dms.get("git"))
        )
    }
}

func getCjpmPath(module: String): Path {
    let tomlFile = DataModel.fromTomlFile("cjpm.lock")
    let cjpmLock = CjpmLock.deserialize(tomlFile)
    let commitId = cjpmLock.requires["tokensplit"].commitId
    return homeDir()
        .info
        .path
        .join(".cjpm")
        .join("git")
        .join(module)
        .join(commitId)
}

// getDictPath() that gets the dict file path
public func getDictPath(path: String, module!: String = ""): String {
    if (module == "") {
        return Path(path).toString()
    }

    try {
        return getCjpmPath("tokensplit").join("data").join("zh").join(path).toString()
    } catch (_: Exception) {
        return Path(path).toString()
    }
}

// checkDictIsLoaded() that checks dict is Loaded
func checkDictIsLoaded(dict: Dict): Bool {
    if (dict.isLoaded == true) {
        return true
    } else {
        throw Exception("Please load dictionary!")
    }
}

// reverse() returns reversed of string ArrayList
func reverse(s: ArrayList<String>): ArrayList<String> {
    var i = 0
    var j = s.size - 1
    while (i < j) {
        var temp = s[i]
        s[i] = s[j]
        s[j] = temp
        i++
        j--
    }
    return s
}

// getFrequency() returns frequency of tokens
func getFrequency(result: ArrayList<String>): HashMap<String, Int64> {
    let resultMap = HashMap<String, Int64>(result.size)
    for (v in result) {
        if (resultMap.contains(v)) {
            resultMap[v]++
        } else {
            resultMap[v] = 1
        }
    }
    return resultMap
}
