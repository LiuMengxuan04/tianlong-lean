import Tianlong.Kinship
import Tianlong.Replay

namespace «天龙»
open «人物»

set_option maxRecDepth 16000
set_option maxHeartbeats 8000000

/-- 每回非空，回次连续，局部编号从 1 开始，显式依赖只能指向更早的事件。 -/
def «章次正确» : Bool :=
  «章目».length == 50 && «章目».zipIdx.all fun ((_, es), i) =>
    !es.isEmpty && es.length < 100 && es.zipIdx.all fun (e, j) =>
      e.«编号» == (i+1)*100+j+1 && e.«前件».all (· < e.«编号»)

theorem «五十回无缺» : «章次正确» = true := by decide +kernel

theorem «全书可回放» : «终局».isSome = true := by decide +kernel

/-- 回放失败时绝不默认断言为真。 -/
def «断言» (r : Option «世界») (test : «世界» → Bool) := r.any test

theorem «杏林交棒» :
    «断言» («读至» 15) (·.«具备» (.«担任» «萧峰» .«丐帮帮主»)) = true ∧
    «断言» («读至» 16) (fun s => !s.«具备» (.«担任» «萧峰» .«丐帮帮主»)) = true := by decide +kernel

theorem «青石桥前后» :
    «断言» («读至» 22) (fun s => s.«具备» (.«误认首领» «段正淳») && !s.«死者».contains «阿朱») = true ∧
    «断言» («读至» 23) (fun s => s.«死者».contains «阿朱» && s.«具备» .«嘱护阿紫» &&
      !s.«具备» .«约赴塞外» && !s.«具备» (.«误认首领» «段正淳»)) = true := by decide +kernel

theorem «虚竹身兼三职» :
    «断言» («读至» 38) (fun s => [«身份».«少林弟子», .«逍遥掌门», .«灵鹫尊主»].all
      (fun r => s.«具备» (.«担任» «虚竹» r))) = true := by decide +kernel

theorem «少室山三兄弟与两家身世» :
    «断言» («读至» 42) (fun s => [«事实».«结义» «萧峰» «虚竹», .«结义» «萧峰» «段誉», .«结义» «虚竹» «段誉»,
      .«认父» «萧峰» «萧远山», .«认父» «虚竹» «玄慈», .«认母» «虚竹» «叶二娘», .«证实首领» «玄慈»].all s.«具备») = true :=
  by decide +kernel

theorem «段誉认父之变» :
    («读至» 47).map «段誉所认之父» = some «段正淳» ∧
    («读至» 48).map «段誉所认之父» = some «段延庆» := by decide +kernel

theorem «雁门终局» :
    «断言» «终局» (fun s =>
      s.«具备» .«终身不侵宋» && !s.«具备» .«辽帝在握» && s.«死者».contains «萧峰» &&
      !s.«死者».contains «段誉» && !s.«死者».contains «虚竹» &&
      s.«具备» (.«担任» «段誉» .«大理皇帝») && s.«具备» (.«担任» «虚竹» .«西夏驸马») &&
      s.«具备» .«帝梦» && !s.«具备» .«谋复燕») = true := by decide +kernel

/-- 有选择地删除事件，与在断点直接终止整本书不同。 -/
theorem «无易容则无误杀» : «删后仍有» 2303 2304 = false := by decide +kernel
theorem «无珍珑则无折箭» : «删后仍有» 3104 5005 = false := by decide +kernel
theorem «去掉天宁寺解围仍能破局» : «删后仍有» 1802 3104 = true := by decide +kernel

end «天龙»
