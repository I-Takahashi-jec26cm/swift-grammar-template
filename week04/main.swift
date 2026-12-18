// week04: 構造体とクラス
// このプログラムは、名前と点数のような「いくつかの値」を1つにまとめて扱う書き方を練習します。
//
// 使い方
//   1. week04 のプロジェクト Swift_week04 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます


let record = (name: "電子太郎", score: 82)

let record2 = (name: "電子花子", score: 55)

struct Student {
    var name: String
    var score: Int
}

let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は\(taro.score)点です")

let students = [
    Student(name: "電子花子", score: 55),
    Student(name: "山田一郎", score: 91),
]

struct Subject{
    var title: String
    var pages : Double
}


func describe(name: String)->String{
    guard let score = scoreOf[name] else{
        return "\(name)は名簿にありません"
    }
    return"\(name)は\(score)点です"
}
print(describe(name: "電子太郎"))


var jiro = Student(name: "電子太郎",score: 58)
jiro.score = 72
print(jiro.score)

let before = Student(name: "電子花子",score:55)
var after = before
after.score = 75
print(before.score)
print(after.score)

class Card {
    var name: String
    var score: Int
    init(name: String, score: Int) {
        self.name = name
        self.score = score
    }
}

let card = Card(name: "電子太郎")
