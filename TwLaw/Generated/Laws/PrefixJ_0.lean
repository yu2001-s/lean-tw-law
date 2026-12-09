import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index

/-! Generated Taiwan legal definitions (PrefixJ_0: 58 laws). -/

namespace TwLaw.Generated.Laws

def law_J0000001 : Law :=
  { pcode := "J0000001", name := "經濟部組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def idx_J0000001 : Index.ArtIndex :=
  (.node "5" .inForce (.node "2" .inForce (.node "10" .inForce (.node "1" .inForce .leaf .leaf) .leaf) (.node "4" .inForce (.node "3" .inForce .leaf .leaf) .leaf)) (.node "8" .inForce (.node "7" .inForce (.node "6" .inForce .leaf .leaf) .leaf) (.node "9" .inForce .leaf .leaf)))

theorem idx_J0000001_sorted : idx_J0000001.isSorted = true := by decide +kernel

def law_J0000010 : Law :=
  { pcode := "J0000010", name := "經濟部國際貿易局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "5-1", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000011 : Law :=
  { pcode := "J0000011", name := "經濟部工業局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000013 : Law :=
  { pcode := "J0000013", name := "經濟部商品檢驗局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000014 : Law :=
  { pcode := "J0000014", name := "經濟部商品檢驗局所屬各分局組織通則", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000015 : Law :=
  { pcode := "J0000015", name := "經濟部中央標準局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000019 : Law :=
  { pcode := "J0000019", name := "經濟部產業園區管理局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000020 : Law :=
  { pcode := "J0000020", name := "經濟部加工出口區管理處所屬各分處組織通則", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000026 : Law :=
  { pcode := "J0000026", name := "經濟部水資源統一規劃委員會組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000028 : Law :=
  { pcode := "J0000028", name := "工業技術研究院設置條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000031 : Law :=
  { pcode := "J0000031", name := "經濟部中央地質調查所組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000032 : Law :=
  { pcode := "J0000032", name := "經濟部國際貿易局所屬各辦事處組織通則", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000034 : Law :=
  { pcode := "J0000034", name := "中華經濟研究院設置條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000036 : Law :=
  { pcode := "J0000036", name := "經濟部中小企業處組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000040 : Law :=
  { pcode := "J0000040", name := "行政院原子能委員會組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000044 : Law :=
  { pcode := "J0000044", name := "行政院原子能委員會核子事故調查評議委員會設置辦法", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000045 : Law :=
  { pcode := "J0000045", name := "行政院原子能委員會核能研究所組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000047 : Law :=
  { pcode := "J0000047", name := "行政院原子能委員會輻射偵測中心組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000048 : Law :=
  { pcode := "J0000048", name := "行政院原子能委員會放射性物料管理局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000051 : Law :=
  { pcode := "J0000051", name := "經濟部標準檢驗局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000052 : Law :=
  { pcode := "J0000052", name := "經濟部標準檢驗局所屬各分局組織通則", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000060 : Law :=
  { pcode := "J0000060", name := "經濟部水資源局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("15", .inForce), ("16", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000061 : Law :=
  { pcode := "J0000061", name := "經濟部智慧財產局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "16-1", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def law_J0000062 : Law :=
  { pcode := "J0000062", name := "經濟部水利署組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000063 : Law :=
  { pcode := "J0000063", name := "經濟部水利署臺北水源特定區管理局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000064 : Law :=
  { pcode := "J0000064", name := "經濟部水利署各區水資源局組織通則", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000067 : Law :=
  { pcode := "J0000067", name := "經濟部水利署各河川局組織通則", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000068 : Law :=
  { pcode := "J0000068", name := "經濟部水利署水利規劃試驗所組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000073 : Law :=
  { pcode := "J0000073", name := "臺灣省自來水股份有限公司暫行組織規程（新 90.03.14 訂定）", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def idx_J0000073 : Index.ArtIndex :=
  (.node "3" .inForce (.node "12" .inForce (.node "10" .inForce (.node "1" .inForce .leaf .leaf) (.node "11" .inForce .leaf .leaf)) (.node "14" .inForce (.node "13" .inForce .leaf .leaf) (.node "2" .inForce .leaf .leaf))) (.node "7" .inForce (.node "5" .inForce (.node "4" .inForce .leaf .leaf) (.node "6" .inForce .leaf .leaf)) (.node "9" .inForce (.node "8" .inForce .leaf .leaf) .leaf)))

theorem idx_J0000073_sorted : idx_J0000073.isSorted = true := by decide +kernel

def law_J0000087 : Law :=
  { pcode := "J0000087", name := "經濟部能源局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000090 : Law :=
  { pcode := "J0000090", name := "經濟部商業發展署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000091 : Law :=
  { pcode := "J0000091", name := "經濟部產業發展署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000092 : Law :=
  { pcode := "J0000092", name := "經濟部國際貿易署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000093 : Law :=
  { pcode := "J0000093", name := "經濟部能源署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000094 : Law :=
  { pcode := "J0000094", name := "經濟部中小及新創企業署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000095 : Law :=
  { pcode := "J0000095", name := "經濟部水利署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000096 : Law :=
  { pcode := "J0000096", name := "經濟部智慧財產局組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000097 : Law :=
  { pcode := "J0000097", name := "經濟部產業園區管理局組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000098 : Law :=
  { pcode := "J0000098", name := "經濟部標準檢驗局組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000099 : Law :=
  { pcode := "J0000099", name := "經濟部地質調查及礦業管理中心組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000100 : Law :=
  { pcode := "J0000100", name := "國家原子能科技研究院設置條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("4", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0000101 : Law :=
  { pcode := "J0000101", name := "核能安全委員會組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0010023 : Law :=
  { pcode := "J0010023", name := "非常時期農礦工商管理條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0010053 : Law :=
  { pcode := "J0010053", name := "經濟部主管財團法人預決算與會計處理及財務報告編製辦法", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/1/1", .inForce), ("1/1/2", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/2/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

private def blk_J0020001_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce), ("1/22", .inForce), ("1/23", .inForce), ("1/24", .inForce), ("1/25", .inForce), ("1/26", .inForce), ("1/27", .inForce), ("1/28", .inForce), ("1/29", .inForce), ("1/30", .inForce), ("1/31", .inForce), ("1/32", .inForce), ("1/33", .inForce), ("1/34", .inForce), ("1/35", .inForce), ("1/36", .inForce), ("1/37", .inForce), ("1/38", .inForce), ("1/39", .inForce), ("1/40", .inForce), ("1/41", .inForce), ("1/42", .inForce), ("1/43", .inForce), ("1/44", .inForce), ("1/45", .inForce), ("1/46", .inForce), ("1/47", .inForce), ("1/48", .inForce), ("1/49", .inForce), ("1/50", .inForce), ("1/51", .inForce), ("1/52", .inForce), ("1/53", .inForce), ("1/54", .inForce), ("1/55", .inForce), ("1/56", .inForce), ("1/57", .inForce), ("1/58", .inForce), ("1/59", .inForce), ("1/60", .inForce), ("1/61", .inForce), ("2", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "10", status := .inForce, subs := [("1", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
  { no := "36", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "37", status := .inForce, subs := [("1", .inForce)] },
  { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("5/4", .inForce), ("6", .inForce), ("7", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "56", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce)] },
  { no := "59", status := .inForce, subs := [("1", .inForce)] },
  { no := "60", status := .inForce, subs := [("1", .inForce)] },
  { no := "61", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "62", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "63", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "64", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] }
]
private def blk_J0020001_1 : List Art := [
  { no := "65", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
  { no := "66", status := .inForce, subs := [("1", .inForce)] },
  { no := "67", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "68", status := .inForce, subs := [("1", .inForce)] },
  { no := "69", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "70", status := .inForce, subs := [("1", .inForce)] },
  { no := "71", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "72", status := .inForce, subs := [("1", .inForce)] },
  { no := "73", status := .inForce, subs := [("1", .inForce)] },
  { no := "74", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "75", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "76", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
  { no := "77", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "78", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "79", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
  { no := "80", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
  { no := "81", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
  { no := "82", status := .inForce, subs := [("1", .inForce)] },
  { no := "83", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce)] },
  { no := "84", status := .inForce, subs := [("1", .inForce)] },
  { no := "85", status := .inForce, subs := [("1", .inForce)] },
  { no := "86", status := .inForce, subs := [("1", .inForce)] },
  { no := "87", status := .inForce, subs := [("1", .inForce)] }
]
def law_J0020001 : Law :=
  { pcode := "J0020001", name := "礦業法", category := .statute, status := .inForce, blocks := [blk_J0020001_0, blk_J0020001_1] }

def law_J0020005 : Law :=
  { pcode := "J0020005", name := "海域石油礦探採條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0020008 : Law :=
  { pcode := "J0020008", name := "礦場安全法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce)] },
    { no := "47", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0020015 : Law :=
  { pcode := "J0020015", name := "礦場法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce)] }
  ]] }

private def blk_J0020019_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("2", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "9", status := .inForce, subs := [("1", .inForce)] },
  { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("4", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "15-1", status := .inForce, subs := [("1", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce)] },
  { no := "19-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "36", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("2", .inForce)] },
  { no := "37", status := .deleted },
  { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "38-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "38-2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "38-3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("2", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("2", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce)] },
  { no := "56", status := .inForce, subs := [("1", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce)] },
  { no := "59", status := .inForce, subs := [("1", .inForce)] }
]
private def blk_J0020019_1 : List Art := [
  { no := "60", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
]
def law_J0020019 : Law :=
  { pcode := "J0020019", name := "石油管理法", category := .statute, status := .inForce, blocks := [blk_J0020019_0, blk_J0020019_1] }

def law_J0020024 : Law :=
  { pcode := "J0020024", name := "緊急時期石油處置辦法", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0020025 : Law :=
  { pcode := "J0020025", name := "土石採取法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "7-2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce)] },
    { no := "47", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "48", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "49", status := .inForce, subs := [("1", .inForce)] },
    { no := "50", status := .inForce, subs := [("1", .inForce)] },
    { no := "51", status := .inForce, subs := [("1", .inForce)] },
    { no := "52", status := .inForce, subs := [("1", .inForce)] },
    { no := "53", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0020040 : Law :=
  { pcode := "J0020040", name := "石油業儲油設備代行檢查機構設置管理辦法", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "7", status := .deleted },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0020042 : Law :=
  { pcode := "J0020042", name := "事業用爆炸物管理條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/1/1", .inForce), ("1/1/2", .inForce), ("1/1/3", .inForce), ("1/1/4", .inForce), ("1/1/5", .inForce), ("1/1/6", .inForce), ("1/1/7", .inForce), ("1/1/8", .inForce), ("1/1/9", .inForce), ("1/1/10", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/2/3", .inForce), ("1/2/4", .inForce), ("1/2/5", .inForce), ("1/2/6", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def law_J0020051 : Law :=
  { pcode := "J0020051", name := "礦災受災地區交通搶通或公共設施重建簡化行政程序辦法", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0020052 : Law :=
  { pcode := "J0020052", name := "地質法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0020060 : Law :=
  { pcode := "J0020060", name := "偏遠與原住民族及離島地區石油設施及運輸費用補助辦法", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/1/1", .inForce), ("1/1/2", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/14/1", .inForce), ("1/14/2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/1/1", .inForce), ("1/1/2", .inForce), ("1/1/3", .inForce), ("1/1/4", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/3", .inForce), ("1/3/1", .inForce), ("1/3/2", .inForce), ("1/3/3", .inForce), ("1/3/4", .inForce), ("1/4", .inForce), ("1/4/1", .inForce), ("1/4/2", .inForce), ("1/4/3", .inForce), ("1/4/4", .inForce), ("1/4/5", .inForce), ("1/4/6", .inForce), ("1/4/7", .inForce), ("1/4/8", .inForce), ("1/5", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/2/1", .inForce), ("5/2/2", .inForce), ("5/2/3", .inForce), ("5/2/4", .inForce), ("5/3", .inForce), ("5/4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("4/6", .inForce), ("4/7", .inForce), ("4/8", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/1/1", .inForce), ("1/1/2", .inForce), ("1/1/3", .inForce), ("1/1/4", .inForce), ("1/1/5", .inForce), ("1/1/6", .inForce), ("1/1/7", .inForce), ("1/1/8", .inForce), ("1/1/9", .inForce), ("1/1/10", .inForce), ("1/1/11", .inForce), ("1/1/12", .inForce), ("1/1/13", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/2/3", .inForce), ("1/2/4", .inForce), ("1/3", .inForce), ("1/3/1", .inForce), ("1/3/2", .inForce), ("1/3/3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/2/1", .inForce), ("5/2/2", .inForce), ("5/2/3", .inForce), ("5/2/4", .inForce), ("5/3", .inForce), ("5/4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/2/1", .inForce), ("3/2/2", .inForce), ("3/2/3", .inForce), ("3/3", .inForce), ("3/4", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/1/1", .inForce), ("1/1/2", .inForce), ("1/1/3", .inForce), ("1/1/4", .inForce), ("1/1/5", .inForce), ("1/1/6", .inForce), ("1/1/7", .inForce), ("1/1/8", .inForce), ("1/1/9", .inForce), ("1/1/10", .inForce), ("1/1/11", .inForce), ("1/1/12", .inForce), ("1/1/13", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/2/3", .inForce), ("1/2/4", .inForce), ("1/3", .inForce), ("1/3/1", .inForce), ("1/3/2", .inForce), ("1/3/3", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/1/1", .inForce), ("1/1/2", .inForce), ("1/1/3", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/2/1", .inForce), ("2/2/2", .inForce), ("2/2/3", .inForce), ("2/2/4", .inForce), ("2/3", .inForce), ("2/3/1", .inForce), ("2/3/2", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("2/9", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "47", status := .deleted },
    { no := "47-1", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "47-2", status := .deleted },
    { no := "48", status := .inForce, subs := [("1", .inForce)] },
    { no := "49", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_J0030008 : Law :=
  { pcode := "J0030008", name := "民營公用事業監督條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce)] }
  ]] }

private def blk_J0030011_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce), ("1/22", .inForce), ("1/23", .inForce), ("1/24", .inForce), ("1/25", .inForce), ("1/26", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("4/5", .inForce), ("4/6", .inForce), ("4/7", .inForce), ("4/8", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce)] },
  { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce)] },
  { no := "36", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "38", status := .inForce, subs := [("1", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce)] },
  { no := "56", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce)] },
  { no := "59", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce), ("7", .inForce)] },
  { no := "60", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "61", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "62", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
  { no := "63", status := .inForce, subs := [("1", .inForce)] },
  { no := "64", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] }
]
private def blk_J0030011_1 : List Art := [
  { no := "65", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "66", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "67", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "68", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "69", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
  { no := "70", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "71", status := .inForce, subs := [("1", .inForce)] },
  { no := "71-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce)] },
  { no := "71-2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "72", status := .inForce, subs := [("1", .inForce)] },
  { no := "73", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
  { no := "74", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("2", .inForce)] },
  { no := "75", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "76", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)] },
  { no := "77", status := .inForce, subs := [("1", .inForce)] },
  { no := "78", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "78-1", status := .inForce, subs := [("1", .inForce)] },
  { no := "79", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "80", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "81", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
  { no := "82", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "83", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "84", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
  { no := "85", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "86", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
  { no := "87", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
  { no := "88", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce)] },
  { no := "89", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "90", status := .inForce, subs := [("1", .inForce)] },
  { no := "91", status := .inForce, subs := [("1", .inForce)] },
  { no := "92", status := .inForce, subs := [("1", .inForce)] },
  { no := "93", status := .inForce, subs := [("1", .inForce)] },
  { no := "94", status := .inForce, subs := [("1", .inForce)] },
  { no := "95", status := .inForce, subs := [("1", .inForce)] },
  { no := "96", status := .inForce, subs := [("1", .inForce)] },
  { no := "97", status := .inForce, subs := [("1", .inForce)] }
]
def law_J0030011 : Law :=
  { pcode := "J0030011", name := "電業法", category := .statute, status := .inForce, blocks := [blk_J0030011_0, blk_J0030011_1] }

end TwLaw.Generated.Laws
