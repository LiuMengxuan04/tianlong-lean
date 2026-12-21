import Tianlong

open «天龙»

private def clean (s : String) : String :=
  ((s.replace "«" "").replace "»" "").replace "天龙." ""

private def display {α : Type} [Repr α] (a : α) : String :=
  clean (reprStr a)

private def name (p : «人物») := (display p).replace "人物." ""

private def showEvent (e : «事件») : IO Unit :=
  IO.println s!"{e.«编号»}  {e.«地点»} · {e.«简述»}"

private def usage := "用法  lake exe tianlong [check | list | chapter N | person 姓名 | event ID | trace ID | without ID | state N]"

private def aliasName : String → String
  | "乔峰" => "萧峰"
  | "庄聚贤" | "铁头人" => "游坦之"
  | "李延宗" => "慕容复"
  | "梦郎" => "虚竹"
  | "梦姑" => "西夏公主"
  | "南海鳄神" => "岳老三"
  | "马夫人" => "康敏"
  | "保定帝" => "段正明"
  | s => s

private def report (e : «事件») : IO Unit := do
  showEvent e
  IO.println ("行动  " ++ (display e.«行为»).replace "行动." "" ++ "    在场  " ++ String.intercalate "、" (e.«在场».map name))
  IO.println s!"前件  {e.«前件»}"
  for (label, fs) in [("需要", e.«条件»), ("撤销", e.«撤销»), ("新增", e.«新增»)] do
    for f in fs do IO.println (label ++ "  " ++ display f)
  for p in e.«身故» do IO.println ("身故  " ++ name p)

private def check : IO UInt32 := do
  let mut s := «开篇»
  for e in «全书» do
    unless «可行» s e do
      IO.eprintln "回放中断"
      report e
      return 1
    s := «改变» s e
  unless «章次正确» do return 1
  let people := («全书».flatMap «事件».«在场»).eraseDups
  IO.println s!"通过  {«章目».length} 回 · {«全书».length} 个事件 · {people.length} 名出场人物"
  return 0

def main (args : List String) : IO UInt32 := do
  match args with
  | [] | ["check"] => return ← check
  | ["-h"] | ["--help"] => IO.println usage
  | ["list"] =>
    for ((t, es), i) in «章目».zipIdx do IO.println s!"第 {i+1} 回  {t}  ·  {es.length} 项"
  | ["person", who] =>
    let es := «全书».filter fun e => e.«在场».any (fun p => name p == aliasName who)
    if es.isEmpty then
      IO.eprintln "人物未收录"
      return 2
    for e in es do showEvent e
  | [cmd, str] =>
    let some i := str.toNat? | IO.eprintln usage; return 2
    if cmd == "chapter" || cmd == "state" then
      if i == 0 || i > «章目».length then
        IO.eprintln "回次范围为 1 至 50"
        return 2
      if cmd == "chapter" then
        let some (t, es) := «章目»[i-1]? | return 2
        IO.println s!"第 {i} 回  {t}"
        for e in es do showEvent e
      else
        let some s := «读至» i | return 1
        IO.println ("已故  " ++ String.intercalate "、" (s.«死者».map name))
        for f in s.«现状» do IO.println (display f)
    else
      let some e := «全书».find? (fun e => e.«编号» == i) | IO.eprintln "事件编号不存在"; return 2
      match cmd with
      | "event" => report e
      | "trace" =>
        IO.println "显式前件及目标，按叙述顺序列出"
        for x in «追溯» i do showEvent x
      | "without" =>
        let kept := («筛选» i «开篇» «全书»).map «事件».«编号»
        IO.println s!"删除 {i} 后保留 {kept.length} 项。下列为删除或失去前提的事件"
        for x in «全书» do
          unless kept.contains x.«编号» do showEvent x
      | _ => IO.eprintln usage; return 2
  | _ => IO.eprintln usage; return 2
  return 0
