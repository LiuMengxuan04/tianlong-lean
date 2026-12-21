# 参与校订

欢迎用中文提交 issue 或 PR。请写明使用的版本、回次、事件编号、当前记录、建议改动及理由。简短转述即可，避免上传小说正文。

1. 角色保存在 `Tianlong/Cast.lean`。新别名可加入 `Main.lean` 的 `aliasName`。避免因改名或易容重复建人。
2. 在相应的 `Tianlong/Books/V*.lean` 文件修改事件。新增事件后同步核对编号、跨回引用、索引与测试。编号取回次乘 100 加回内序号。
3. 需要改变世界状态时，优先使用有类型的事实。若要新增前件，检查删去它后，后续动作是否真的失去了必要条件。若只是前后相邻，列表顺序已能表达这一点。
4. 在 `Tianlong/Proofs.lean` 加入可复核的结论，或在 `Tests.lean` 增加一个应被拒绝的反例。不要使用跳过证明的占位符。
5. 更新 `docs/INDEX.md` 和 README 中受到影响的数字或示例。提交前运行下面的命令。

```sh
lake build
lake env lean Tests.lean
lake exe tianlong check
```

对校订有分歧时，请分别说明原作直接给出的证据和为了可计算性采用的假设。
