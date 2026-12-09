import TwLaw.Kernel.Basic
import TwLaw.Kernel.Index
import TwLaw.Kernel.Fault
import TwLaw.Generated.Laws.PrefixD_3
import TwLaw.Generated.Laws.PrefixG_2
import TwLaw.Generated.Laws.PrefixH_1
import TwLaw.Generated.Laws.PrefixJ_3
import TwLaw.Generated.Laws.PrefixK_0
import TwLaw.Generated.Laws.PrefixK_3
import TwLaw.Generated.Laws.PrefixL_1
import TwLaw.Generated.Laws.PrefixN_0
import TwLaw.Generated.Laws.PrefixO_0

/-! Kernel-proved fault certificates: UnbalancedParens (12 faults). -/

namespace TwLaw.Generated.Faults
open TwLaw.Generated.Laws

def fault_UnbalancedParens_0001 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "D0060026",
    srcArt := "32",
    srcLoc := some { artIdx := 32, artNo := "32" },
    targetLaw := some "D0060026",
    targetArt := some "32",
    evidence := .parensUnbalanced '（' '）' "編具原住民保留地伐木計畫層報中央林業主管機關核定後，報請直轄市或縣(市）主管機關公開標售。" }
theorem fault_UnbalancedParens_0001_ok :
    fault_UnbalancedParens_0001.ok law_D0060026 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0002 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "D0060026",
    srcArt := "37",
    srcLoc := some { artIdx := 37, artNo := "37" },
    targetLaw := some "D0060026",
    targetArt := some "37",
    evidence := .parensUnbalanced '（' '）' "鄉（鎮、市、區）公所於原住民保留地公共造產之竹木，屬於鄉（鎮、市)所有。" }
theorem fault_UnbalancedParens_0002_ok :
    fault_UnbalancedParens_0002.ok law_D0060026 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0003 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "G0380069",
    srcArt := "44",
    srcLoc := some { artIdx := 44, artNo := "44" },
    targetLaw := some "G0380069",
    targetArt := some "44",
    evidence := .parensUnbalanced '（' '）' "業理事出缺，應由具有該資格之候補理事遞補，並報請直轄市政府財政局或縣市）政府備查。 理事、監事出缺遞補後仍有不足時，除理事、監事人數未達章程規定名額半數，應自" }
theorem fault_UnbalancedParens_0003_ok :
    fault_UnbalancedParens_0003.ok law_G0380069 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0004 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "H0060038",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "H0060038",
    targetArt := some "4",
    evidence := .parensUnbalanced '（' '）' "，包括足夠之評鑑領域專家學者、完善之評鑑委員遴選與培訓制度、足夠之專兼）任行政人員與健全之組織及會計制度。" }
theorem fault_UnbalancedParens_0004_ok :
    fault_UnbalancedParens_0004.ok law_H0060038 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0005 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "H0150012",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "H0150012",
    targetArt := some "2",
    evidence := .parensUnbalanced '（' '）' "教職員薪額分為三十六級，其計敘標準，分別依所附教職員敘薪標準表（附表（一）及各級學校教職員薪級表（附表（二）、（三）、（四）、（五）、（六）暨其所附說明" }
theorem fault_UnbalancedParens_0005_ok :
    fault_UnbalancedParens_0005.ok law_H0150012 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0006 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "J0110041",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "J0110041",
    targetArt := some "2",
    evidence := .parensUnbalanced '（' '）' "（含其他鹵族離子）Cl-，including other halide） 二百五十（mg/L）以上。 三、特殊成分： （一）游離二氧化碳（CO2） 二百五十" }
theorem fault_UnbalancedParens_0006_ok :
    fault_UnbalancedParens_0006.ok law_J0110041 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0007 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "K0020036",
    srcArt := "12",
    srcLoc := some { artIdx := 12, artNo := "12" },
    targetLaw := some "K0020036",
    targetArt := some "12",
    evidence := .parensUnbalanced '「' '」' "計畫，主管機關應備齊相關之地籍藍晒圖、範圍圖、基地附近地區發展現況資料」都市計畫圖或非都市土地使用分區圖及用地編定圖等，再次會同都市計畫、地政、環保、交通等有關" }
theorem fault_UnbalancedParens_0007_ok :
    fault_UnbalancedParens_0007.ok law_K0020036 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0008 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "K0020058",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "K0020058",
    targetArt := some "2",
    evidence := .parensUnbalanced '（' '）' "人以上或運送之危險物品發生爆炸、燃燒或有毒液（氣）體、放射性物質洩漏等）交通事故。 五、鐵路交通事故：指列車在鐵路上行駛，因天然、人為等因素致人傷亡，或致列車" }
theorem fault_UnbalancedParens_0008_ok :
    fault_UnbalancedParens_0008.ok law_K0020058 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0009 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "K0090038",
    srcArt := "3",
    srcLoc := some { artIdx := 2, artNo := "3" },
    targetLaw := some "K0090038",
    targetArt := some "3",
    evidence := .parensUnbalanced '（' '）' "學校法、高級中學法、國民教育法規定之學校或幼兒教育及照顧法規定之幼兒園（含社區或部落互助教保服務中心。 五、圖書館：指符合圖書館法第四條第二項第二款規定之圖書" }
theorem fault_UnbalancedParens_0009_ok :
    fault_UnbalancedParens_0009.ok law_K0090038 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0010 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "L0030041",
    srcArt := "1",
    srcLoc := some { artIdx := 0, artNo := "1" },
    targetLaw := some "L0030041",
    targetArt := some "1",
    evidence := .parensUnbalanced '（' '）' "病毒或寄生蟲；去活化的生物有機體；經處理的活細胞；或天然／純化的免疫原（包括於宿主細胞中製造之基因重組成份、共價結合物、合成抗原、聚核酸（如質體、去氧核醣核酸" }
theorem fault_UnbalancedParens_0010_ok :
    fault_UnbalancedParens_0010.ok law_L0030041 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0011 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "N0050017",
    srcArt := "4",
    srcLoc := some { artIdx := 3, artNo := "4" },
    targetLaw := some "N0050017",
    targetArt := some "4",
    evidence := .parensUnbalanced '（' '）' "金額＝平均日投保薪資 ｘ 職業病失能給付日數－原已領取普通失能給付日數）〕 前項被保險人請領職業病失能年金給付者，除依本條例第五十三條規定發給年金外，應於發給" }
theorem fault_UnbalancedParens_0011_ok :
    fault_UnbalancedParens_0011.ok law_N0050017 none none = true := by
  decide +kernel

def fault_UnbalancedParens_0012 : Fault :=
  { kind := .unbalancedParens,
    srcLaw := "O0020134",
    srcArt := "2",
    srcLoc := some { artIdx := 1, artNo := "2" },
    targetLaw := some "O0020134",
    targetArt := some "2",
    evidence := .parensUnbalanced '「' '」' "、「電能、汽油」、「電能、柴油」、「電能（增程）」、「汽油（油電）」、「柴油（油電）、「汽油（電能）」之車輛。但車輛於我國能源效率標示中之純電行程測試值達八十公" }
theorem fault_UnbalancedParens_0012_ok :
    fault_UnbalancedParens_0012.ok law_O0020134 none none = true := by
  decide +kernel

end TwLaw.Generated.Faults
