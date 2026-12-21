import Tianlong

open «天龙» «人物»

-- 保留 2303 的编号和亲缘揭示，仅删掉易容事实，验证条件确实参与判定。
def noMask (e : «事件») : «事件» :=
  if e.«编号» == 2303 then
    { e with «新增» := e.«新增».erase (.«假扮» «阿朱» «段正淳») }
  else e

#guard («回放» «开篇» ((«至回» 22) ++ («第23回».take 3).map noMask)).isSome
#guard («回放» «开篇» ((«至回» 22) ++ («第23回».take 4).map noMask)).isNone

-- 尝试让阿朱在第二十四回行动。编号和前件均合法，但人物已经身故。
def intrusion : «事件» :=
  { «编号» := 2499, «简述» := "阿朱再见萧峰", «行为» := .«相遇»,
    «地点» := "马家", «在场» := [«阿朱», «萧峰»], «前件» := [2305] }

#guard («回放» «开篇» («至回» 23 ++ [intrusion])).isNone
#guard («回放» «开篇» («至回» 23 ++ [{ intrusion with «在场» := [«阿紫», «萧峰»] }])).isSome
#guard («回放» «开篇» («第1回» ++ «第1回»)).isNone
#guard («回放» «开篇» «第50回»).isNone
#guard («追溯» 5005).any (fun e => e.«编号» == 3104)
#guard («追溯» 2304).all (fun e => e.«编号» ≤ 2304)

#print axioms «全书可回放»
#print axioms «雁门终局»
#print axioms «筛后可行»
