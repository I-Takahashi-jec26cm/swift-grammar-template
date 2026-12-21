// week05 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week05/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。
// week05: 列挙型と switch
// このプログラムは、決まった選択肢から1つを選ぶ型（列挙型）と、それを switch で分ける書き方を練習します。
//
// 使い方
//   1. week05 のプロジェクト Swift_week05 の main.swift を開く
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
enum Grade{
    case good
    case pass
    case fail
}
let grade = Grade.pass
switch grade{
case .good:
    print("よくできました")
case .pass:
    print("合格")
case .fail:
    print("再テスト")
}

struct Student{
    var name: String
    var score: Int
}
let taro = Student(name: "電子太郎", score: 82)
print("\(taro.name)は\(taro.score)tennです")

//step1
let score=72//型推論によりint
print(score)
switch score{
case 80...100: print("よくできましたわ")
case 72:       print("すごいですわ")
case 60..<80:  print("合格ですわ")
default:       print("再テストよ")//自動ブレイクするんだこれ
    
}

//れんしゅー
let age = 8
print(age)
switch age{
case 0...5: print("無料")
case 6...12: print("子供料金")
default : print("大人料金")

}

let battery = 35
print(battery)
switch battery{
case 50...100: print("十分です")
case 20..<50: print("少ないです")
default: print("充電してください")
}

func judgeGrade(score: Int) -> Grade{
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
    default: return .fail
    }
}
func judgeGrade(score: Int) -> Grade {
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
    default: return .fail
    }
}
print(judgeGrade(score: 72))   // pass

func judgeGrade(score: Int) -> Grade {
    switch score {
    case 80...100: return .good
    case 60..<80: return .pass
        default: return .fail
    }
}
