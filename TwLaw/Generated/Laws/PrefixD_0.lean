import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index

/-! Generated Taiwan legal definitions (PrefixD_0: 85 laws). -/

namespace TwLaw.Generated.Laws

def law_D0000001 : Law :=
  { pcode := "D0000001", name := "內政部組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def idx_D0000001 : Index.ArtIndex :=
  (.node "4" .inForce (.node "2" .inForce (.node "1" .inForce .leaf .leaf) (.node "3" .inForce .leaf .leaf)) (.node "6" .inForce (.node "5" .inForce .leaf .leaf) (.node "7" .inForce .leaf .leaf)))

theorem idx_D0000001_sorted : idx_D0000001.isSorted = true := by decide +kernel

def law_D0000008 : Law :=
  { pcode := "D0000008", name := "內政部營建署組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000015 : Law :=
  { pcode := "D0000015", name := "內政部警政署組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("15", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def law_D0000022 : Law :=
  { pcode := "D0000022", name := "中央警察大學組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000027 : Law :=
  { pcode := "D0000027", name := "國家公園管理處組織通則", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000031 : Law :=
  { pcode := "D0000031", name := "各省市警察學校組織通則", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000034 : Law :=
  { pcode := "D0000034", name := "臺灣警察專科學校組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000036 : Law :=
  { pcode := "D0000036", name := "內政部警政署保安警察總隊組織通則", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000038 : Law :=
  { pcode := "D0000038", name := "內政部警政署水上警察局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/2/3", .inForce), ("1/2/4", .inForce), ("1/2/5", .inForce), ("1/2/6", .inForce), ("1/2/7", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000043 : Law :=
  { pcode := "D0000043", name := "內政部警政署國道公路警察局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce), ("2/8", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000044 : Law :=
  { pcode := "D0000044", name := "蒙藏委員會組織法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000045 : Law :=
  { pcode := "D0000045", name := "蒙古盟部旗組織法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000046 : Law :=
  { pcode := "D0000046", name := "蒙古盟部旗組織法施行條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000051 : Law :=
  { pcode := "D0000051", name := "內政部兒童局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000053 : Law :=
  { pcode := "D0000053", name := "內政部警政署國家公園警察大隊組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000059 : Law :=
  { pcode := "D0000059", name := "內政部警政署航空警察局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "11", status := .deleted },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "14", status := .deleted },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def law_D0000065 : Law :=
  { pcode := "D0000065", name := "內政部役政署組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000067 : Law :=
  { pcode := "D0000067", name := "金門馬祖東沙南沙地區未登記土地總登記委員會組織規程", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000068 : Law :=
  { pcode := "D0000068", name := "內政部警政署刑事警察局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce), ("15", .inForce), ("16", .inForce), ("17", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000069 : Law :=
  { pcode := "D0000069", name := "內政部消防署組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce), ("1/22", .inForce), ("1/23", .inForce), ("1/24", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def law_D0000070 : Law :=
  { pcode := "D0000070", name := "內政部消防署港務消防隊組織通則", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000071 : Law :=
  { pcode := "D0000071", name := "內政部建築研究所組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000077 : Law :=
  { pcode := "D0000077", name := "直轄市縣（市）不動產糾紛調處委員會設置及調處辦法", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce), ("1/17", .inForce), ("1/18", .inForce), ("1/19", .inForce), ("1/20", .inForce), ("1/21", .inForce), ("1/22", .inForce), ("1/23", .inForce), ("1/24", .inForce), ("1/25", .inForce), ("1/26", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/2/3", .inForce), ("1/2/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def idx_D0000077 : Index.ArtIndex :=
  (.node "2" .inForce (.node "14" .inForce (.node "11" .inForce (.node "10" .inForce (.node "1" .inForce .leaf .leaf) .leaf) (.node "13" .inForce (.node "12" .inForce .leaf .leaf) .leaf)) (.node "17" .inForce (.node "16" .inForce (.node "15" .inForce .leaf .leaf) .leaf) (.node "19" .inForce (.node "18" .inForce .leaf .leaf) .leaf))) (.node "4" .inForce (.node "22" .inForce (.node "21" .inForce (.node "20" .inForce .leaf .leaf) .leaf) (.node "3" .inForce (.node "23" .inForce .leaf .leaf) .leaf)) (.node "7" .inForce (.node "6" .inForce (.node "5" .inForce .leaf .leaf) .leaf) (.node "9" .inForce (.node "8" .inForce .leaf .leaf) .leaf))))

theorem idx_D0000077_sorted : idx_D0000077.isSorted = true := by decide +kernel

def law_D0000103 : Law :=
  { pcode := "D0000103", name := "內政部警政署鐵路警察局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000104 : Law :=
  { pcode := "D0000104", name := "內政部警政署臺灣保安警察總隊組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000105 : Law :=
  { pcode := "D0000105", name := "內政部警政署警察電訊所組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000106 : Law :=
  { pcode := "D0000106", name := "內政部警政署港務警察局組織通則", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000107 : Law :=
  { pcode := "D0000107", name := "內政部警政署警察廣播電臺組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000108 : Law :=
  { pcode := "D0000108", name := "內政部警政署民防防情指揮管制所組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000109 : Law :=
  { pcode := "D0000109", name := "內政部警政署警察機械修理廠組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000112 : Law :=
  { pcode := "D0000112", name := "內政部空中勤務總隊組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000113 : Law :=
  { pcode := "D0000113", name := "省參議會組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000114 : Law :=
  { pcode := "D0000114", name := "市參議會組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000115 : Law :=
  { pcode := "D0000115", name := "縣參議會組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000116 : Law :=
  { pcode := "D0000116", name := "設治局組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000117 : Law :=
  { pcode := "D0000117", name := "海南特區行政長官公署組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000118 : Law :=
  { pcode := "D0000118", name := "海南建省籌備委員會組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000122 : Law :=
  { pcode := "D0000122", name := "行政院客家委員會法規委員會組織規程", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000123 : Law :=
  { pcode := "D0000123", name := "行政院原住民族委員會組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "7-1", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "7-2", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def law_D0000128 : Law :=
  { pcode := "D0000128", name := "行政院原住民族委員會文化園區管理局組織條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000129 : Law :=
  { pcode := "D0000129", name := "行政院客家委員會組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000131 : Law :=
  { pcode := "D0000131", name := "行政院客家委員會臺灣客家文化中心籌備處暫行組織規程", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000135 : Law :=
  { pcode := "D0000135", name := "內政部移民署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000148 : Law :=
  { pcode := "D0000148", name := "警察消防海巡移民空勤人員及協勤民力安全基金設置管理條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000153 : Law :=
  { pcode := "D0000153", name := "中央選舉委員會組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("6/3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000158 : Law :=
  { pcode := "D0000158", name := "客家委員會組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000159 : Law :=
  { pcode := "D0000159", name := "內政部警政署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000160 : Law :=
  { pcode := "D0000160", name := "內政部建築研究所組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000161 : Law :=
  { pcode := "D0000161", name := "內政部役政署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000172 : Law :=
  { pcode := "D0000172", name := "原住民族委員會組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
  ]] }

def law_D0000173 : Law :=
  { pcode := "D0000173", name := "客家委員會客家文化發展中心組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000174 : Law :=
  { pcode := "D0000174", name := "原住民族委員會原住民族文化發展中心組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000242 : Law :=
  { pcode := "D0000242", name := "內政部消防署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000243 : Law :=
  { pcode := "D0000243", name := "內政部國土管理署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000244 : Law :=
  { pcode := "D0000244", name := "內政部國家公園署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000283 : Law :=
  { pcode := "D0000283", name := "國家海洋科技營運中心設置條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("4", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0000284 : Law :=
  { pcode := "D0000284", name := "內政部新住民發展署組織法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0010001 : Law :=
  { pcode := "D0010001", name := "內政部處務規程", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def idx_D0010001 : Index.ArtIndex :=
  (.node "2" .inForce (.node "14" .inForce (.node "11" .inForce (.node "10" .inForce (.node "1" .inForce .leaf .leaf) .leaf) (.node "13" .inForce (.node "12" .inForce .leaf .leaf) .leaf)) (.node "17" .inForce (.node "16" .inForce (.node "15" .inForce .leaf .leaf) .leaf) (.node "19" .inForce (.node "18" .inForce .leaf .leaf) .leaf))) (.node "5" .inForce (.node "22" .inForce (.node "21" .inForce (.node "20" .inForce .leaf .leaf) .leaf) (.node "4" .inForce (.node "3" .inForce .leaf .leaf) .leaf)) (.node "8" .inForce (.node "7" .inForce (.node "6" .inForce .leaf .leaf) .leaf) (.node "9" .inForce .leaf .leaf))))

theorem idx_D0010001_sorted : idx_D0010001.isSorted = true := by decide +kernel

def law_D0010002 : Law :=
  { pcode := "D0010002", name := "內政部部務會報規則", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0010135 : Law :=
  { pcode := "D0010135", name := "內政部國家公園署太魯閣國家公園管理處辦事細則", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020001 : Law :=
  { pcode := "D0020001", name := "國民大會代表選舉罷免法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce)] },
    { no := "47", status := .inForce, subs := [("1", .inForce)] }
  ]] }

private def blk_D0020002_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce)] },
  { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("7/5", .inForce)] },
  { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "36", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "56", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce)] },
  { no := "59", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "60", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "61", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "62", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "63", status := .inForce, subs := [("1", .inForce)] },
  { no := "64", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] }
]
private def blk_D0020002_1 : List Art := [
  { no := "65", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "66", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "67", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "68", status := .inForce, subs := [("1", .inForce)] },
  { no := "69", status := .inForce, subs := [("1", .inForce)] },
  { no := "70", status := .inForce, subs := [("1", .inForce)] },
  { no := "71", status := .inForce, subs := [("1", .inForce)] }
]
def law_D0020002 : Law :=
  { pcode := "D0020002", name := "國民大會代表選舉罷免法施行條例", category := .statute, status := .repealed, blocks := [blk_D0020002_0, blk_D0020002_1] }

def law_D0020003 : Law :=
  { pcode := "D0020003", name := "國民大會代表立法院立法委員選舉總事務所組織條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020004 : Law :=
  { pcode := "D0020004", name := "國民大會代表立法院立法委員選舉補充條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020006 : Law :=
  { pcode := "D0020006", name := "立法院立法委員選舉罷免法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce)] },
    { no := "47", status := .inForce, subs := [("1", .inForce)] }
  ]] }

private def blk_D0020007_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce)] },
  { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("7/1", .inForce), ("7/2", .inForce), ("7/3", .inForce), ("7/4", .inForce), ("7/5", .inForce)] },
  { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "36", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)] },
  { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce)] },
  { no := "56", status := .inForce, subs := [("1", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "59", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "60", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "61", status := .inForce, subs := [("1", .inForce)] },
  { no := "62", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "63", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "64", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
]
private def blk_D0020007_1 : List Art := [
  { no := "65", status := .inForce, subs := [("1", .inForce)] },
  { no := "66", status := .inForce, subs := [("1", .inForce)] },
  { no := "67", status := .inForce, subs := [("1", .inForce)] },
  { no := "68", status := .inForce, subs := [("1", .inForce)] }
]
def law_D0020007 : Law :=
  { pcode := "D0020007", name := "立法院立法委員選舉罷免法施行條例", category := .statute, status := .repealed, blocks := [blk_D0020007_0, blk_D0020007_1] }

def law_D0020008 : Law :=
  { pcode := "D0020008", name := "監察院監察委員選舉罷免法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce), ("10/1", .inForce), ("10/2", .inForce), ("11", .inForce), ("12", .inForce), ("13", .inForce), ("14", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020009 : Law :=
  { pcode := "D0020009", name := "監察院監察委員選舉罷免法施行條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] }
  ]] }

private def blk_D0020010_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "5-1", status := .inForce, subs := [("1", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "8", status := .deleted },
  { no := "9", status := .deleted },
  { no := "10", status := .inForce, subs := [("1", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("4/4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "36", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
  { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "37-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "38", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "48-1", status := .inForce, subs := [("1", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "51-1", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "51-2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "51-3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "56", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("9/1", .inForce), ("9/2", .inForce), ("9/3", .inForce), ("10", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] }
]
private def blk_D0020010_1 : List Art := [
  { no := "59", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("4", .inForce), ("5", .inForce), ("5/1", .inForce), ("5/2", .inForce), ("5/3", .inForce), ("6", .inForce)] },
  { no := "59-1", status := .inForce, subs := [("1", .inForce)] },
  { no := "60", status := .inForce, subs := [("1", .inForce)] },
  { no := "61", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "62", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "63", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "64", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)] },
  { no := "65", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "66", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "67", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "68", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
  { no := "69", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
  { no := "70", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
  { no := "70-1", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
  { no := "71", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "72", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "73", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "73-1", status := .inForce, subs := [("1", .inForce)] },
  { no := "74", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "75", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "76", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
  { no := "77", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "78", status := .inForce, subs := [("1", .inForce)] },
  { no := "79", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "80", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "81", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "82", status := .inForce, subs := [("1", .inForce)] },
  { no := "83", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("4/3", .inForce), ("5", .inForce)] },
  { no := "84", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "85", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "86", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "86-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "87", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "88", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "89", status := .inForce, subs := [("1", .inForce)] },
  { no := "90", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "91", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "92", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "93", status := .inForce, subs := [("1", .inForce)] },
  { no := "94", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "95", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "96", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "97", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "98", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
  { no := "98-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "98-2", status := .inForce, subs := [("1", .inForce)] },
  { no := "99", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "100", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "101", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce)] },
  { no := "102", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "103", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "103-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "104", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "104-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "105", status := .inForce, subs := [("1", .inForce)] },
  { no := "106", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "107", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
  { no := "108", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "109", status := .inForce, subs := [("1", .inForce)] },
  { no := "110", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("6/1", .inForce), ("6/2", .inForce), ("7", .inForce), ("8", .inForce), ("9", .inForce), ("10", .inForce)] },
  { no := "111", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "112", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "113", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "114", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] }
]
private def blk_D0020010_2 : List Art := [
  { no := "115", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "116", status := .inForce, subs := [("1", .inForce)] },
  { no := "117", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "118", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "119", status := .inForce, subs := [("1", .inForce)] },
  { no := "120", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "121", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "122", status := .inForce, subs := [("1", .inForce)] },
  { no := "123", status := .inForce, subs := [("1", .inForce)] },
  { no := "124", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "125", status := .inForce, subs := [("1", .inForce)] },
  { no := "126", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
  { no := "127", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "128", status := .inForce, subs := [("1", .inForce)] },
  { no := "129", status := .inForce, subs := [("1", .inForce)] },
  { no := "130", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "131", status := .inForce, subs := [("1", .inForce)] },
  { no := "132", status := .deleted },
  { no := "133", status := .inForce, subs := [("1", .inForce)] },
  { no := "134", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] }
]
def law_D0020010 : Law :=
  { pcode := "D0020010", name := "公職人員選舉罷免法", category := .statute, status := .inForce, blocks := [blk_D0020010_0, blk_D0020010_1, blk_D0020010_2] }

def idx_D0020010 : Index.ArtIndex :=
  (.node "42" .inForce (.node "130" .inForce (.node "113" .inForce (.node "105" .inForce (.node "102" .inForce (.node "100" .inForce (.node "10" .inForce (.node "1" .inForce .leaf .leaf) .leaf) (.node "101" .inForce .leaf .leaf)) (.node "104" .inForce (.node "103-1" .inForce (.node "103" .inForce .leaf .leaf) .leaf) (.node "104-1" .inForce .leaf .leaf))) (.node "11" .inForce (.node "108" .inForce (.node "107" .inForce (.node "106" .inForce .leaf .leaf) .leaf) (.node "109" .inForce .leaf .leaf)) (.node "111" .inForce (.node "110" .inForce .leaf .leaf) (.node "112" .inForce .leaf .leaf)))) (.node "122" .inForce (.node "118" .inForce (.node "116" .inForce (.node "115" .inForce (.node "114" .inForce .leaf .leaf) .leaf) (.node "117" .inForce .leaf .leaf)) (.node "120" .inForce (.node "12" .inForce (.node "119" .inForce .leaf .leaf) .leaf) (.node "121" .inForce .leaf .leaf))) (.node "127" .inForce (.node "125" .inForce (.node "124" .inForce (.node "123" .inForce .leaf .leaf) .leaf) (.node "126" .inForce .leaf .leaf)) (.node "129" .inForce (.node "128" .inForce .leaf .leaf) (.node "13" .inForce .leaf .leaf))))) (.node "27" .inForce (.node "19" .inForce (.node "14" .inForce (.node "133" .inForce (.node "132" .deleted (.node "131" .inForce .leaf .leaf) .leaf) (.node "134" .inForce .leaf .leaf)) (.node "17" .inForce (.node "16" .inForce (.node "15" .inForce .leaf .leaf) .leaf) (.node "18" .inForce .leaf .leaf))) (.node "23" .inForce (.node "21" .inForce (.node "20" .inForce (.node "2" .inForce .leaf .leaf) .leaf) (.node "22" .inForce .leaf .leaf)) (.node "25" .inForce (.node "24" .inForce .leaf .leaf) (.node "26" .inForce .leaf .leaf)))) (.node "35" .inForce (.node "31" .inForce (.node "3" .inForce (.node "29" .inForce (.node "28" .inForce .leaf .leaf) .leaf) (.node "30" .inForce .leaf .leaf)) (.node "33" .inForce (.node "32" .inForce .leaf .leaf) (.node "34" .inForce .leaf .leaf))) (.node "39" .inForce (.node "37-1" .inForce (.node "37" .inForce (.node "36" .inForce .leaf .leaf) .leaf) (.node "38" .inForce .leaf .leaf)) (.node "40" .inForce (.node "4" .inForce .leaf .leaf) (.node "41" .inForce .leaf .leaf)))))) (.node "70" .inForce (.node "55" .inForce (.node "5-1" .inForce (.node "47" .inForce (.node "45" .inForce (.node "44" .inForce (.node "43" .inForce .leaf .leaf) .leaf) (.node "46" .inForce .leaf .leaf)) (.node "49" .inForce (.node "48-1" .inForce (.node "48" .inForce .leaf .leaf) .leaf) (.node "5" .inForce .leaf .leaf))) (.node "51-3" .inForce (.node "51-1" .inForce (.node "51" .inForce (.node "50" .inForce .leaf .leaf) .leaf) (.node "51-2" .inForce .leaf .leaf)) (.node "53" .inForce (.node "52" .inForce .leaf .leaf) (.node "54" .inForce .leaf .leaf)))) (.node "62" .inForce (.node "59-1" .inForce (.node "58" .inForce (.node "57" .inForce (.node "56" .inForce .leaf .leaf) .leaf) (.node "59" .inForce .leaf .leaf)) (.node "60" .inForce (.node "6" .inForce .leaf .leaf) (.node "61" .inForce .leaf .leaf))) (.node "67" .inForce (.node "65" .inForce (.node "64" .inForce (.node "63" .inForce .leaf .leaf) .leaf) (.node "66" .inForce .leaf .leaf)) (.node "69" .inForce (.node "68" .inForce .leaf .leaf) (.node "7" .inForce .leaf .leaf))))) (.node "86" .inForce (.node "78" .inForce (.node "73-1" .inForce (.node "72" .inForce (.node "71" .inForce (.node "70-1" .inForce .leaf .leaf) .leaf) (.node "73" .inForce .leaf .leaf)) (.node "76" .inForce (.node "75" .inForce (.node "74" .inForce .leaf .leaf) .leaf) (.node "77" .inForce .leaf .leaf))) (.node "82" .inForce (.node "80" .inForce (.node "8" .deleted (.node "79" .inForce .leaf .leaf) .leaf) (.node "81" .inForce .leaf .leaf)) (.node "84" .inForce (.node "83" .inForce .leaf .leaf) (.node "85" .inForce .leaf .leaf)))) (.node "93" .inForce (.node "9" .deleted (.node "88" .inForce (.node "87" .inForce (.node "86-1" .inForce .leaf .leaf) .leaf) (.node "89" .inForce .leaf .leaf)) (.node "91" .inForce (.node "90" .inForce .leaf .leaf) (.node "92" .inForce .leaf .leaf))) (.node "98" .inForce (.node "96" .inForce (.node "95" .inForce (.node "94" .inForce .leaf .leaf) .leaf) (.node "97" .inForce .leaf .leaf)) (.node "98-2" .inForce (.node "98-1" .inForce .leaf .leaf) (.node "99" .inForce .leaf .leaf)))))))

theorem idx_D0020010_sorted : idx_D0020010.isSorted = true := by decide +kernel

def law_D0020011 : Law :=
  { pcode := "D0020011", name := "公職人員選舉罷免法施行細則", category := .order, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce), ("3/7", .inForce), ("3/8", .inForce), ("3/9", .inForce), ("3/10", .inForce), ("3/11", .inForce), ("3/12", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce), ("7", .inForce), ("8", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21-1", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce)] },
    { no := "47", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "48", status := .inForce, subs := [("1", .inForce)] },
    { no := "49", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "50", status := .inForce, subs := [("1", .inForce)] },
    { no := "50-1", status := .inForce, subs := [("1", .inForce)] },
    { no := "51", status := .inForce, subs := [("1", .inForce)] },
    { no := "52", status := .inForce, subs := [("1", .inForce)] },
    { no := "53", status := .inForce, subs := [("1", .inForce)] },
    { no := "54", status := .inForce, subs := [("1", .inForce)] },
    { no := "55", status := .inForce, subs := [("1", .inForce)] },
    { no := "56", status := .inForce, subs := [("1", .inForce)] },
    { no := "57", status := .inForce, subs := [("1", .inForce)] },
    { no := "58", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "59", status := .inForce, subs := [("1", .inForce)] },
    { no := "60", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020012 : Law :=
  { pcode := "D0020012", name := "省政府組織法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020014 : Law :=
  { pcode := "D0020014", name := "市組織法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("3/6", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "47", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "48", status := .inForce, subs := [("1", .inForce)] },
    { no := "49", status := .inForce, subs := [("1", .inForce)] },
    { no := "50", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020016 : Law :=
  { pcode := "D0020016", name := "縣組織法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "33", status := .inForce, subs := [("1", .inForce)] },
    { no := "34", status := .inForce, subs := [("1", .inForce)] },
    { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "36", status := .inForce, subs := [("1", .inForce)] },
    { no := "37", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
    { no := "38", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "39", status := .inForce, subs := [("1", .inForce)] },
    { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "41", status := .inForce, subs := [("1", .inForce)] },
    { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "44", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce)] },
    { no := "45", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "47", status := .inForce, subs := [("1", .inForce)] },
    { no := "48", status := .inForce, subs := [("1", .inForce)] },
    { no := "49", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "50", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "52", status := .inForce, subs := [("1", .inForce)] },
    { no := "53", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020017 : Law :=
  { pcode := "D0020017", name := "縣組織法施行法", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("4/1", .inForce), ("4/2", .inForce), ("5", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] }
  ]] }

private def blk_D0020019_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce)] },
  { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "36", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "37", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)] },
  { no := "38", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("3", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce)] },
  { no := "56", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "59", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] },
  { no := "60", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "61", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "62", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "63", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "64", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("2", .inForce)] }
]
private def blk_D0020019_1 : List Art := [
  { no := "65", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "66", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "67", status := .inForce, subs := [("1", .inForce)] },
  { no := "68", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "69", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "70", status := .inForce, subs := [("1", .inForce)] }
]
def law_D0020019 : Law :=
  { pcode := "D0020019", name := "鄉鎮組織暫行條例", category := .statute, status := .repealed, blocks := [blk_D0020019_0, blk_D0020019_1] }

def law_D0020020 : Law :=
  { pcode := "D0020020", name := "中華民國國徽國旗法", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020022 : Law :=
  { pcode := "D0020022", name := "服制條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020023 : Law :=
  { pcode := "D0020023", name := "國葬法", category := .statute, status := .inForce, blocks := [[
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
    { no := "12", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020024 : Law :=
  { pcode := "D0020024", name := "公葬條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020027 : Law :=
  { pcode := "D0020027", name := "監督寺廟條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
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

def law_D0020033 : Law :=
  { pcode := "D0020033", name := "紀念日及節日實施辦法", category := .order, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("2", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/7/1", .inForce), ("1/7/2", .inForce), ("1/7/3", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce)] },
    { no := "5-1", status := .inForce, subs := [("1", .inForce)] },
    { no := "5-2", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] }
  ]] }

def law_D0020034 : Law :=
  { pcode := "D0020034", name := "墳墓設置管理條例", category := .statute, status := .repealed, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("2/6", .inForce), ("2/7", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] },
    { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "21", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "24", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
    { no := "29", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "30", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "31", status := .inForce, subs := [("1", .inForce)] },
    { no := "32", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020036 : Law :=
  { pcode := "D0020036", name := "第一屆資深中央民意代表自願退職條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/2/1", .inForce), ("1/2/2", .inForce), ("1/2/3", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] },
    { no := "11", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce)] },
    { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce)] },
    { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce)] },
    { no := "14", status := .inForce, subs := [("1", .inForce)] },
    { no := "15", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "16", status := .inForce, subs := [("1", .inForce)] },
    { no := "17", status := .inForce, subs := [("1", .inForce)] }
  ]] }

def law_D0020039 : Law :=
  { pcode := "D0020039", name := "地方民意代表費用支給及村里長事務補助費補助條例", category := .statute, status := .inForce, blocks := [[
    { no := "1", status := .inForce, subs := [("1", .inForce)] },
    { no := "2", status := .inForce, subs := [("1", .inForce)] },
    { no := "3", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce)] },
    { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
    { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
    { no := "6", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
    { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
    { no := "7-1", status := .inForce, subs := [("1", .inForce)] },
    { no := "8", status := .inForce, subs := [("1", .inForce)] },
    { no := "9", status := .inForce, subs := [("1", .inForce)] },
    { no := "10", status := .inForce, subs := [("1", .inForce)] }
  ]] }

private def blk_D0020040_0 : List Art := [
  { no := "1", status := .inForce, subs := [("1", .inForce)] },
  { no := "2", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce), ("1/15", .inForce), ("1/16", .inForce)] },
  { no := "3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/1/1", .inForce), ("2/1/2", .inForce), ("2/1/3", .inForce), ("2/1/4", .inForce), ("2/1/5", .inForce), ("2/2", .inForce), ("2/2/1", .inForce), ("2/2/2", .inForce), ("2/2/3", .inForce), ("2/2/4", .inForce), ("2/2/5", .inForce), ("2/2/6", .inForce), ("2/2/7", .inForce), ("2/2/8", .inForce), ("2/2/9", .inForce), ("2/2/10", .inForce), ("2/3", .inForce), ("2/3/1", .inForce), ("2/3/2", .inForce), ("2/3/3", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "4", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "5", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "6", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "7", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "8", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
  { no := "9", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "10", status := .inForce, subs := [("1", .inForce)] },
  { no := "11", status := .inForce, subs := [("1", .inForce)] },
  { no := "12", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "13", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce), ("1/11", .inForce), ("1/12", .inForce), ("1/13", .inForce), ("1/14", .inForce)] },
  { no := "14", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce)] },
  { no := "15", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("1/10", .inForce)] },
  { no := "16", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce)] },
  { no := "17", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "18", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "19", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "20", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "21", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "21-1", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("2", .inForce)] },
  { no := "21-2", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "22", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "23", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "24", status := .inForce, subs := [("1", .inForce)] },
  { no := "25", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "26", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "27", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "28", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "29", status := .inForce, subs := [("1", .inForce)] },
  { no := "30", status := .inForce, subs := [("1", .inForce)] },
  { no := "31", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "32", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("2/3", .inForce), ("2/4", .inForce), ("2/5", .inForce), ("3", .inForce)] },
  { no := "33", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce)] },
  { no := "34", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "35", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "35-1", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce), ("2/1", .inForce), ("2/2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "35-2", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "35-3", status := .inForce, subs := [("1", .inForce)] },
  { no := "36", status := .deleted },
  { no := "36-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "36-2", status := .inForce, subs := [("1", .inForce)] },
  { no := "36-3", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "37", status := .deleted },
  { no := "37-1", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "38", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "39", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "40", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "41", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("2", .inForce)] },
  { no := "42", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce), ("6", .inForce)] },
  { no := "43", status := .inForce, subs := [("1", .inForce)] },
  { no := "44", status := .inForce, subs := [("1", .inForce)] },
  { no := "45", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "46", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
  { no := "47", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("2", .inForce)] },
  { no := "48", status := .inForce, subs := [("1", .inForce)] },
  { no := "49", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "50", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "51", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "52", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("1/5", .inForce), ("1/6", .inForce), ("1/7", .inForce), ("1/8", .inForce), ("1/9", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "53", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "54", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("3/1", .inForce), ("3/2", .inForce), ("3/3", .inForce), ("3/4", .inForce), ("3/5", .inForce), ("4", .inForce)] },
  { no := "55", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce), ("1/4", .inForce), ("2", .inForce)] }
]
private def blk_D0020040_1 : List Art := [
  { no := "56", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "57", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "58", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "59", status := .inForce, subs := [("1", .inForce)] },
  { no := "60", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "61", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "62", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "63", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "64", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "65", status := .inForce, subs := [("1", .inForce)] },
  { no := "66", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "67", status := .inForce, subs := [("1", .inForce)] },
  { no := "68", status := .inForce, subs := [("1", .inForce)] },
  { no := "69", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce)] },
  { no := "70", status := .inForce, subs := [("1", .inForce)] },
  { no := "71", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "72", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "73", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "74", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "75", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "76", status := .inForce, subs := [("1", .inForce)] },
  { no := "77", status := .inForce, subs := [("1", .inForce)] },
  { no := "78", status := .inForce, subs := [("1", .inForce)] },
  { no := "79", status := .inForce, subs := [("1", .inForce)] },
  { no := "80", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "81", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "82", status := .inForce, subs := [("1", .inForce), ("1/1", .inForce), ("1/2", .inForce), ("1/3", .inForce)] },
  { no := "83", status := .inForce, subs := [("1", .inForce)] },
  { no := "84", status := .inForce, subs := [("1", .inForce)] },
  { no := "85", status := .inForce, subs := [("1", .inForce)] },
  { no := "86", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "87", status := .inForce, subs := [("1", .inForce)] },
  { no := "88", status := .inForce, subs := [("1", .inForce)] },
  { no := "89", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "90", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "91", status := .inForce, subs := [("1", .inForce)] },
  { no := "92", status := .inForce, subs := [("1", .inForce)] },
  { no := "93", status := .inForce, subs := [("1", .inForce)] },
  { no := "94", status := .inForce, subs := [("1", .inForce)] },
  { no := "95", status := .inForce, subs := [("1", .inForce)] },
  { no := "96", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce), ("4", .inForce), ("5", .inForce)] },
  { no := "97", status := .inForce, subs := [("1", .inForce), ("2", .inForce), ("3", .inForce)] },
  { no := "98", status := .inForce, subs := [("1", .inForce)] },
  { no := "99", status := .inForce, subs := [("1", .inForce)] },
  { no := "100", status := .inForce, subs := [("1", .inForce)] },
  { no := "101", status := .inForce, subs := [("1", .inForce)] },
  { no := "102", status := .inForce, subs := [("1", .inForce), ("2", .inForce)] },
  { no := "103", status := .inForce, subs := [("1", .inForce)] },
  { no := "104", status := .inForce, subs := [("1", .inForce)] },
  { no := "105", status := .inForce, subs := [("1", .inForce)] }
]
def law_D0020040 : Law :=
  { pcode := "D0020040", name := "殯葬管理條例", category := .statute, status := .inForce, blocks := [blk_D0020040_0, blk_D0020040_1] }

end TwLaw.Generated.Laws
