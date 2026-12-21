import Tianlong.Laws
import Tianlong.Story

namespace «天龙»

/-- 删除指定事件。逐项尝试原来的动作，跳过失去前提的项，不补写新情节。 -/
def «筛选» (omitId : Nat) (s : «世界») : List «事件» → List «事件»
  | [] => []
  | e :: es =>
    if e.«编号» != omitId && «可行» s e then e :: «筛选» omitId («改变» s e) es
    else «筛选» omitId s es

theorem «筛后可行» (i : Nat) (s : «世界») (xs : List «事件») :
    («回放» s («筛选» i s xs)).isSome = true := by
  induction xs generalizing s with
  | nil => rfl
  | cons e es ih =>
    rw [«筛选»]
    split
    next h =>
      rw [«回放», ite_eq_left (Bool.and_eq_true_iff.mp h).2]
      exact ih _
    next => exact ih _

def «删后仍有» (i j : Nat) : Bool :=
  («筛选» i «开篇» «全书»).any (fun e => e.«编号» == j)

/-- 只沿显式前件倒查。编号有序时一次逆序扫描即可求出目标的传递前件。 -/
def «追溯» (id : Nat) : List «事件» :=
  let ids := «全书».foldr (fun e acc =>
    if acc.contains e.«编号» then e.«前件» ++ acc else acc) [id]
  «全书».filter (fun e => ids.contains e.«编号»)

end «天龙»
