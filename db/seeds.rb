Choice.destroy_all
Question.destroy_all
Rank.destroy_all

q = Question.create!(position: 1, body: "エレベーターで知らない人と2人きり。\nどうする？")
q.choices.create!([
  { position: 1, score: 3,  body: "息を止めて気配を消す",                 reaction: "たぶん気づかれてます" },
  { position: 2, score: 10, body: "「何階まで行けば勝ちですか？」と聞く", reaction: "相手はもう階段を使います" },
  { position: 3, score: 0,  body: "階数表示を見つめる",                   reaction: "全人類がそうしてます" },
  { position: 4, score: 6,  body: "心の中で相手にあだ名をつける",         reaction: "口に出さなければセーフ" },
])
 
q = Question.create!(position: 2, body: "冷蔵庫を開けたのに、\n何を取りに来たか忘れた。どうする？")
q.choices.create!([
  { position: 1, score: 6,  body: "冷蔵庫に「何だっけ？」と聞く", reaction: "冷たい返事が来そうです" },
  { position: 2, score: 0,  body: "閉めて思い出す",               reaction: "電気代にやさしい" },
  { position: 3, score: 10, body: "涼みに来たことにして住む",     reaction: "家賃は麦茶でお願いします" },
  { position: 4, score: 3,  body: "とりあえず麦茶を飲む",         reaction: "麦茶はすべてを解決します" },
])
 
q = Question.create!(position: 3, body: "道でハトと目が合った。\nどうする？")
q.choices.create!([
  { position: 1, score: 10, body: "首の動きを合わせて群れに入る",     reaction: "新入りとして歓迎されました" },
  { position: 2, score: 3,  body: "軽く会釈する",                     reaction: "礼儀正しい" },
  { position: 3, score: 6,  body: "先に目をそらしたら負けだと思う",   reaction: "ハトは勝負に気づいてません" },
  { position: 4, score: 0,  body: "気にせず歩く",                     reaction: "ハトもそう思ってます" },
])
 
q = Question.create!(position: 4, body: "カップ麺の3分間、\n何をして待つ？")
q.choices.create!([
  { position: 1, score: 0,  body: "スマホを見る",                     reaction: "気づけば5分たってるやつ" },
  { position: 2, score: 6,  body: "麺を応援する",                     reaction: "麺もコシを入れて頑張ってます" },
  { position: 3, score: 3,  body: "フタのすき間から様子をうかがう",   reaction: "湯気が逃げてます" },
  { position: 4, score: 10, body: "麺と一緒に自分も湯船につかる",     reaction: "のびるのはどっちだ" },
])
 
q = Question.create!(position: 5, body: "お風呂で最初に洗うのは？")
q.choices.create!([
  { position: 1, score: 3,  body: "なぜか左ひじ",               reaction: "右ひじが嫉妬してます" },
  { position: 2, score: 0,  body: "頭か体",                     reaction: "お手本のような入浴" },
  { position: 3, score: 10, body: "シャンプーのボトル",         reaction: "まさか洗われる側になるとは" },
  { position: 4, score: 6,  body: "その日いちばん頑張った部位", reaction: "いい上司になれます" },
])
 
q = Question.create!(position: 6, body: "靴下の片方が見つからない。\nどうする？")
q.choices.create!([
  { position: 1, score: 6,  body: "残された片方をなぐさめる",       reaction: "今夜は一緒にいてあげてください" },
  { position: 2, score: 10, body: "旅に出たと信じて帰りを待つ",     reaction: "絵はがきが届くといいですね" },
  { position: 3, score: 3,  body: "左右違うまま出かける",           reaction: "それ、おしゃれで通せます" },
  { position: 4, score: 0,  body: "別の靴下を履く",                 reaction: "切り替えが早い" },
])
 
q = Question.create!(position: 7, body: "自動ドアが反応してくれない。\nどうする？")
q.choices.create!([
  { position: 1, score: 10, body: "ドアが心を開くまで語りかける",     reaction: "先に店員さんが開けてくれました" },
  { position: 2, score: 6,  body: "自分の存在を疑いはじめる",         reaction: "大丈夫、ちゃんといます" },
  { position: 3, score: 0,  body: "一歩下がってもう一度進む",         reaction: "冷静な対応です" },
  { position: 4, score: 3,  body: "手を振ってアピールする",           reaction: "中の人が振り返してます" },
])
 
# かなり変な質問
q = Question.create!(position: 8, body: "朝起きたら、\nひざが敬語で退職届を出してきた。どうする？")
q.choices.create!([
  { position: 1, score: 3,  body: "とりあえず退職理由を聞く",             reaction: "「階段がつらくて」とのことです" },
  { position: 2, score: 10, body: "受理して、ひじを後任に昇進させる",     reaction: "ひじ、初日から逆に曲がってます" },
  { position: 3, score: 6,  body: "有給と湿布を増やして引き止める",       reaction: "ホワイトな体ですね" },
  { position: 4, score: 0,  body: "夢だと思って二度寝する",               reaction: "起きたら退職届が2枚に" },
])
 
q = Question.create!(position: 9, body: "スーパーで最後の1個の\nプリンを見つけた。どうする？")
q.choices.create!([
  { position: 1, score: 6,  body: "「待たせたな」と言って取る",       reaction: "プリンも震えてます" },
  { position: 2, score: 3,  body: "周りを見てから素早く取る",         reaction: "動きが完全にプロ" },
  { position: 3, score: 0,  body: "普通に買う",                       reaction: "おいしく食べてください" },
  { position: 4, score: 10, body: "プリンに選ばれるまで正座で待つ",   reaction: "閉店のお時間です" },
])
 
q = Question.create!(position: 10, body: "寝る前、\n最後にすることは？")
q.choices.create!([
  { position: 1, score: 0,  body: "目覚ましをセットする",                               reaction: "明日のあなたが感謝してます" },
  { position: 2, score: 6,  body: "枕に今日の出来事を報告する",                         reaction: "枕は口がかたいので安心です" },
  { position: 3, score: 10, body: "天井に「本日の営業は終了しました」と告げる",         reaction: "またのご来店をお待ちしております" },
  { position: 4, score: 3,  body: "布団の中でベストポジションを探す",                   reaction: "見つけた頃には朝です" },
])

Rank.create!([
  { min_score: 0,  max_score: 9,   name: "無味無臭の白米",             character_name: "無味無臭の白米",             image: "LV01.png", description: "普通すぎて、逆に心配です。" },
  { min_score: 10, max_score: 19,  name: "角の丸い豆腐",               character_name: "角の丸い豆腐",               image: "LV02.png", description: "ほぼ普通。醤油をかければ化けるかも。" },
  { min_score: 20, max_score: 29,  name: "寝ぐせのハト",               character_name: "寝ぐせのハト",               image: "LV03.png", description: "群れに混ざれています。頭以外は。" },
  { min_score: 30, max_score: 39,  name: "靴下だけ派手なサラリーマン",  character_name: "靴下だけ派手なサラリーマン",   image: "LV04.png", description: "隠せているつもりですか？" },
  { min_score: 40, max_score: 49,  name: "二足歩行をはじめた柴犬",      character_name: "二足歩行をはじめた柴犬",      image: "LV05.png", description: "そろそろ周りがザワつき始めています。" },
  { min_score: 50, max_score: 59,  name: "逆立ちで出勤するペンギン",    character_name: "逆立ちで出勤するペンギン",    image: "LV06.png", description: "本人だけが普通だと思っています。" },
  { min_score: 60, max_score: 69,  name: "会議中に踊りだすワカメ",      character_name: "会議中に踊りだすワカメ",      image: "LV07.png", description: "誰も止め方を知りません。" },
  { min_score: 70, max_score: 79,  name: "自分を電車だと思っているカバ", character_name: "自分を電車だと思っているカバ", image: "LV08.png", description: "まもなく発車します。お下がりください。" },
  { min_score: 80, max_score: 89,  name: "三輪車で銀河を走るおじさん",   character_name: "三輪車で銀河を走るおじさん",  image: "LV09.png", description: "もう地球の法律では裁けません。" },
  { min_score: 90, max_score: 100, name: "全宇宙ヘンテコ大明神",        character_name: "全宇宙ヘンテコ大明神",        image: "LV10.png", description: "測定器が壊れました。弁償してください。" },
])
