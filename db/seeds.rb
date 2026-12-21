Choice.destroy_all
Question.destroy_all
Rank.destroy_all

q = Question.create!(position: 1, body: "身の回りのものに、\nつい名前をつけたくなる？")
q.choices.create!([
  { position: 1, score: 10, body: "よくある。すでに名前がついているものもある", reaction: "その子たち、きっと喜んでます" },
  { position: 2, score: 6,  body: "ときどきある。愛着がわいたものにはつける",   reaction: "愛着、大事です" },
  { position: 3, score: 3,  body: "あまりない。考えてみたことはある",           reaction: "考えたことはあるんですね" },
  { position: 4, score: 0,  body: "ない。ものはそのままでいい",                 reaction: "潔い" },
])
# 2問目以降も position: 2, 3 … と同じ形で追加

Rank.create!([
  { min_score: 0,  max_score: 29,  name: "まっすぐ一般人",   character_name: "ふつうのフツオ",   image: "LV1.png", description: "…" },
  { min_score: 30, max_score: 59,  name: "ちょいヘンテコ",   character_name: "ちょびヘン",       image: "LV2.png", description: "…" },
  { min_score: 60, max_score: 89,  name: "立派なヘンテコ",   character_name: "ヘンテコ丸",       image: "LV3.png", description: "…" },
  { min_score: 90, max_score: 100, name: "伝説のヘンテコ",   character_name: "ヘンテコキング",   image: "LV4.png", description: "…" },
])
