import Tianlong.Model

namespace «天龙»

/-- 将任何一段成功的回放切开，前后两段在同一个中间世界衔接。 -/
theorem «切分» (s : «世界») (xs ys : List «事件») :
    «回放» s (xs ++ ys) = («回放» s xs).bind (fun t => «回放» t ys) := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.cons_append, «回放»]
    split
    · exact ih _
    · rfl

/-- 对任意剧本成立。前缀中的死亡不能被后续事件撤销。 -/
theorem «死亡不可逆» {s t : «世界»} {xs : List «事件»} (p : «人物»)
    (h : «回放» s xs = some t) (d : p ∈ s.«死者») : p ∈ t.«死者» := by
  induction xs generalizing s with
  | nil =>
    simp [«回放»] at h
    exact h ▸ d
  | cons x xs ih =>
    rw [«回放»] at h
    split at h
    · exact ih h (List.mem_append_right _ d)
    · contradiction

theorem «死者不能出场» {s : «世界»} {e : «事件»} (p : «人物»)
    (h : «可行» s e = true) (d : p ∈ s.«死者») : p ∉ e.«在场» := by
  intro hp
  have live := (Bool.and_eq_true_iff.mp h).2
  have := List.all_eq_true.mp live p hp
  exact (by simpa using this : ¬ s.«死者».contains p = true) (List.contains_iff_mem.mpr d)

/-- 若一段叙事能走完，则任一初始死者均未在这段叙事中行动。 -/
theorem «后文无死者» {s t : «世界»} {xs : List «事件»} (p : «人物»)
    (h : «回放» s xs = some t) (d : p ∈ s.«死者») :
    ∀ e ∈ xs, p ∉ e.«在场» := by
  induction xs generalizing s with
  | nil => simp
  | cons x xs ih =>
    rw [«回放»] at h
    split at h
    next ok =>
      intro e he
      rcases List.mem_cons.mp he with rfl | he
      · exact «死者不能出场» p ok d
      · exact ih h (List.mem_append_right _ d) e he
    next => contradiction

/-- 前件必须已经发生，不能拿尚未发生的结局为开篇作证。 -/
theorem «前件已经发生» {s : «世界»} {e : «事件»} (h : «可行» s e = true) :
    ∀ i ∈ e.«前件», i ∈ s.«经历» := by
  simp only [«可行», Bool.and_eq_true, List.all_eq_true, List.contains_iff_mem] at h
  exact h.1.1.1.2

end «天龙»
