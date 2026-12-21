import Tianlong.Story

namespace «天龙»
open «人物»

/-- 只记录本模型用到的血缘。none 表示未建模。 -/
def «生父» : «人物» → Option «人物»
  | «段誉» => some «段延庆»
  | «钟灵» | «木婉清» | «王语嫣» | «阿朱» | «阿紫» => some «段正淳»
  | «虚竹» => some «玄慈»
  | «萧峰» => some «萧远山»
  | «慕容复» => some «慕容博»
  | _ => none

def «生母» : «人物» → Option «人物»
  | «段誉» => some «刀白凤»
  | «钟灵» => some «甘宝宝»
  | «木婉清» => some «秦红棉»
  | «王语嫣» => some «王夫人»
  | «阿朱» | «阿紫» => some «阮星竹»
  | «虚竹» => some «叶二娘»
  | _ => none

/-- 两人都要有已知生父。两个 none 不能推出同父。 -/
def «同父» (x y : «人物») : Prop := ∃ p, «生父» x = some p ∧ «生父» y = some p

theorem «段氏五女» (x : «人物») :
    «生父» x = some «段正淳» ↔ x ∈ [«钟灵», «木婉清», «王语嫣», «阿朱», «阿紫»] := by
  cases x <;> decide

theorem «段誉与五女不同父» (x : «人物») (h : x ∈ [«钟灵», «木婉清», «王语嫣», «阿朱», «阿紫»]) :
    ¬ «同父» «段誉» x := by
  rintro ⟨p, hp, hx⟩
  rw [(«段氏五女» x).mpr h] at hx
  simp [«生父»] at hp
  subst p
  contradiction

theorem «朱紫同胞» : «同父» «阿朱» «阿紫» ∧ «生母» «阿朱» = some «阮星竹» ∧ «生母» «阿紫» = some «阮星竹» :=
  ⟨⟨«段正淳», rfl, rfl⟩, rfl, rfl⟩

def «核亲» : «事实» → Bool
  | .«认父» x p => «生父» x == some p
  | .«认母» x p => «生母» x == some p
  | _ => true

theorem «认亲符合谱系» : «全书».all (fun e => e.«新增».all «核亲») = true := by decide +kernel

/-- 名分与血缘有别。用第 48 回的揭示更新读者所见的父亲。 -/
def «段誉所认之父» (s : «世界») : «人物» :=
  if s.«具备» (.«认父» «段誉» «段延庆») then «段延庆» else «段正淳»

end «天龙»
