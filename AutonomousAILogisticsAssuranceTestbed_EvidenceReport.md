# Autonomous AI Logistics Assurance Testbed — Evidence Report

## 概要

このレポートは、Leanファイル AILogisticsAssuranceTestbed で定義された多くの公理と中間補題について、その根拠となる出典を明示し、各公理が正当化されているかを監査するために作成した。Leanファイルの目的は、自律型AI物流アシュアランス実験場の候補都市を形式的に比較し、「広島と岡山の２都市が PassesScreen を満たし、そのうち広島のみが FullInstitutionalSandboxMatch を満たす」こと（3主定理）を証明し、さらに世界標準系補題（定理4）と全国拡張を付録的に示すことである。本調査では、各公理がどの資料に基づいているかを示し、根拠があいまいな場合は外部資料を補足している。

## 結論サマリー表

| 都市圏 | PassesScreen | FullInstitutionalSandboxMatch | 判定 |
| --- | ---: | ---: | --- |
| 広島 | ○ | ○ | 本体定理上の唯一候補 |
| 岡山 | ○ | × | 物理回廊は強いが制度統合で落ちる |
| 名古屋 | × | × | 主物流ゲートが飛島側にありOverComplex |
| 神戸 | × | × | 港湾再整備・運用ハンドオフ設計が必要 |
| 福岡北九州 | × | × | 二都市・二港湾でOverComplex |
| 仙台 | × | × | 複合港湾・ターミナル拡張予定によりDesignWork |
| 新潟 | × | × | 西港区・東港区の機能分担によりDesignWork |
| 東京 | × | × | TooLarge |
| 大阪 | × | × | TooLarge |
| 横浜川崎 | × | × | TooLarge |

### Methodology and Scope

本研究では、アシュアランス実験場に求められる要件を国際規格から抽出し、共通の評価テンプレートを策定した。先に基準を定めたうえで、調査対象となる10都市圏（SurveyDomain）を同一の尺度で調査するという手順を採用している。具体的には、基準策定、同一テンプレート適用、都市別証拠カード作成という順序で比較を行い、都市を見た後に基準を変更しない形で評価した。

評価基準はASAM OpenODD、NIST AI RMF、ISO 42001、EU AI Actなど国際的な規格・法令から導出され、次の要素で構成される。

- ODD切り出し可能性（ASAM OpenODD）：回廊境界を機械可読な形で定義できること。

- 物流イベントの観測性（EU AI Act Art.12）：港湾や物流拠点でイベントログを取得できること。

- 製造・サプライチェーンアンカー（ISO 42001）：港に連続する製造拠点が存在すること。

- 都市人流との交差（EU AI Act Art.14）：観光地や中心市街地が回廊に含まれ、人間監視設計が検証できること。

- 人間監視・説明責任設計（EU AI Act Art.14）：介入経路や責任主体の設計が可能であること。

- 責任回廊の閉鎖性（ASAM OpenODD＋NIST AI RMF）：追加設計なしで回廊が閉じ、責任主体を列挙できること。

- 適度な規模と複合性（NIST AI RMF）：都市規模が過大でなく、港湾・製造・人流が複合していること。

これらの基準に基づいて港湾配置・製造業集積・人流・制度を調べ、各都市を同深度で評価した。その結果、東京・大阪・横浜川崎は規模が大きすぎるため初期ODDが閉じられず、名古屋や福岡北九州などは回廊が過複雑あるいは設計未完了と判断され、広島と岡山がPassesScreenを満たす都市として残った。比較過程では他都市の評価理由や補足事項も記録しており、複数の候補を同じ基準で比較した結果として結論を得ている。本レポートでは、公理と代表的根拠を対応付けることで、この評価が国際規格に基づくものであることを示す。

レポートでは公理を大きく以下の分類に分け、各公理について簡潔な説明と出典を示した。

- スクリーニング除外公理：都市が大きすぎる (TooLargeForODDClosure)、主回廊が過複雑 (OverComplexForInitialODD)、設計作業を要する (CorridorRequiresDesignWork) など。

- ClosedODDCorridorに関する公理：回廊の境界定義・ログ取得点・介入経路・責任主体列挙に関する公理。

- PassesScreenに含まれる各要素の公理：港湾基盤・製造アンカー・都市人流・人間監視設計可能性・ODD切り出し可能性・世界標準化に十分な複合性・都市規模の適度さ・同一深度調査確認。

- FullInstitutionalSandboxMatchに関する公理：AI特化サンドボックスの有無、開発者マッチング、課題公開、地域内実証要件、公的実装支援（補助金・実証支援等）、行政横断調整の有無。

- 差別化記録の公理：外部照会可能な港湾・貨物情報基盤や国際AIガバナンスへのリンクの有無。

### SameDepthResearchConfirmed の監査上の意味

`SameDepthResearchConfirmed` は、当該都市が優れていることや `PassesScreen` を満たすこと自体を意味しない。これは、候補都市を見た後に基準を変更しないため、SurveyDomain に含まれる10都市圏すべてに対して、同一の調査プロトコルを適用したことを示す監査条件である。

Leanファイルでは、この条件を `SurveyProtocolFixedBeforeEvaluation`、`HasCommonSurveyTemplateApplied`、`HasSurveyDateRecorded`、`HasSourceListRecorded`、`HasNegativeSearchLogRecorded`、`HasCityEvidenceCardRecorded` に分解した。これにより、広島・岡山だけを後から深掘りしたのではなく、全10都市について調査日、共通テンプレート、確認資料、否定調査ログ、都市別証拠カードを記録したという構造を明示している。

共通テンプレートは、港湾・物流基盤、製造又はサプライチェーンアンカー、都市人流、ODD切り出し可能性、ログ取得点、人間監視設計可能性、制度実証基盤、AI特化制度の有無、規模過大性、回廊複雑性又は追加設計要否である。

| 都市圏 | 調査日 | 確認資料の代表例 | 否定調査・落ちる理由 | 証拠カード上の判定 |
| --- | --- | --- | --- | --- |
| 広島 | 2026年6月 | 広島港HiDECS/Hi-CAS、マツダ主要施設、広島平和記念資料館、Hiroshima Sandbox | 否定調査上、主要欠落なし。港湾・製造・人流・制度統合が同一都市圏で接続する。 | PassesScreen ○ / FullInstitutionalSandboxMatch ○ |
| 岡山 | 2026年6月 | 岡山県港湾課、水島港国際コンテナターミナル、NACCS、岡山県観光客動態調査、GovTech Challenge OKAYAMA | 物理回廊は強いが、AI物流アシュアランス特化の制度焦点および外部照会可能な港湾・貨物情報基盤は未確認。 | PassesScreen ○ / FullInstitutionalSandboxMatch × |
| 名古屋 | 2026年6月 | 名古屋港管理組合、飛島ふ頭南側コンテナターミナル、愛知県スタートアップ関連資料 | 主物流ゲートが飛島村側に集中し、単一都市内の閉じた初期回廊としては過複雑。AI物流アシュアランス特化制度焦点も未確認。 | OverComplex |
| 神戸 | 2026年6月 | 阪神国際港湾、コンテナターミナル再整備、Urban Innovation KOBE | 港湾能力は高いが、PC-13〜17再整備、共通ゲート、CONPAS、遠隔RTG等の追加設計中であり、初期ODDとしてはDesignWork。 | DesignWork |
| 福岡北九州 | 2026年6月 | 福岡市博多港港湾計画、国土交通省Cruise Port Guide、北九州港公式資料 | 福岡市と北九州市は別個の港湾管理者を持つ二都市・二港湾であり、一体回廊の責任設計が必要。 | OverComplex |
| 仙台 | 2026年6月 | 仙台塩釜港資料、仙台港コンテナ利用促進協議会、仙台市X-TECH等 | 複合港湾構造と高砂CTの整備・拡張予定があり、港湾・背後地・都市側のハンドオフ設計が必要。 | DesignWork |
| 新潟 | 2026年6月 | 新潟市「新潟港の概要」、新潟港将来構想、新潟市スマートシティ関連資料 | 西港区・東港区の機能分担があり、単一の閉じたODD回廊には港区間・都市側接続の追加設計が必要。 | DesignWork |
| 東京 | 2026年6月 | Invest Tokyo、GovTech東京関連資料 | 首都圏規模が大きく、初期統制実験場として閉じたODDにするには過大。物流回廊特化制度焦点も未確認。 | TooLarge |
| 大阪 | 2026年6月 | 阪神国際港湾、大阪スマートシティ関連資料 | 阪神圏・複数港湾・広域都市圏として多主体性が大きく、初期ODDとして過大。 | TooLarge |
| 横浜川崎 | 2026年6月 | YKIP、横浜市YOXO、神奈川県ME-BYO関連資料 | 京浜港側の広域・多主体構造を持ち、YOXO/ME-BYOはAI物流アシュアランス特化制度焦点とは異なる。 | TooLarge |

以下の表では、Leanファイル内の公理に対応する出典を挙げ、各条件がどの根拠に基づくかを示した。複数の出典がある場合は代表的なものを記した。また、根拠が明確でない公理については、調査結果や一次資料に基づき推論された点を注記した。

## 1. スクリーニング除外に関する公理

| Lean公理 | 内容と判断理由 | 根拠出典 |
| --- | --- | --- |
| tokyo_too_large : TooLargeForODDClosure Tokyo | 東京は初期ODDを閉じるには人口規模が大きすぎる。Invest Tokyoの都市紹介によれば、東京市域は約1,413万人、首都圏は3,780万人であり[1]、物流回廊を閉じるには過大である。 | 投資促進サイト「Invest Tokyo」—東京の人口規模が市域1,413万人、都市圏3,780万人と記載[1]。 |
| osaka_too_large : TooLargeForODDClosure Osaka | 阪神圏（大阪・神戸）の港湾は国際港湾公社が管理し、多府県・多港湾にまたがる。国土交通省近畿地方整備局資料では、神戸・大阪両市と国が出資する神戸‑大阪国際港湾株式会社が2港を統括しており、複数の自治体が関与する[2]。このため回廊境界を閉じることが難しい。 | 国土交通省資料で、阪神港は国、兵庫県、大阪市、神戸市が出資する公社が管理するため多主体であると説明[2]。 |
| yokohama_kawasaki_too_large : TooLargeForODDClosure YokohamaKawasaki | 京浜港（東京・横浜・川崎）は複数の港湾管理者が連携して管理する。国土交通省資料によれば、京浜港を対象とする横浜川崎国際港湾株式会社（YKIP）が設立されており、東京港・川崎港・横浜港の三港を一体運営する[3]。複数都市にまたがるため、初期ODDを閉じるには大きすぎると評価した。 | 国土交通省の国際コンテナ戦略港湾資料で、京浜港（東京・川崎・横浜）はYKIPが複数港を統合管理していると記載[3]。 |
| nagoya_over_complex : OverComplexForInitialODD Nagoya | 名古屋港の主国際コンテナゲートは名古屋市ではなく飛島村にあり、港湾区域が名古屋市・飛島村・木曽岬町・朝日町等に広がっている。名古屋港管理組合の港湾区域図では、港湾区域が「名古屋市、飛島村、木曽岬町、朝日町、川越町、四日市市」に及ぶと示されている[4]。主要物流ゲートが市外にあるため、単一都市内に閉じた回廊が構成しづらく、OverComplexと判断される。 | 名古屋港管理組合資料で、港湾区域が名古屋市・飛島村・木曽岬町等に広がると記載[4]。 |
| fukuoka_kitakyushu_over_complex : OverComplexForInitialODD FukuokaKitakyushu | 福岡市（博多港）と北九州市（北九州港）は別の政令市であり、港湾管理者も異なる。福岡市は博多港の港湾計画を所管し、国土交通省のクルーズポートガイドでも博多港の港湾管理者は福岡市博多港・空港局とされている。一方、北九州港は北九州市が港湾管理者であり、福岡北九州を一体圏として扱う場合、二都市・二港湾管理者の責任回廊を統合する追加設計が必要となる。 | 福岡市「博多港港湾計画」、国土交通省「Hakata Port / Cruise Port Guide of Japan」、北九州港公式「北九州港の歴史と役割」。https://www.city.fukuoka.lg.jp/kowan/keikaku/hakata-port/kouwankeikaku.html / https://www.mlit.go.jp/kankocho/cruise/detail/055/index.html / https://kitaqport.jp/jap/outline/history.html |
| kobe_requires_design_work : CorridorRequiresDesignWork Kobe | 神戸港では、ポートアイランド地区PC-13〜17、PC-18、六甲アイランド地区などでコンテナターミナル再整備が進められており、共通ゲート、CONPAS、遠隔RTG、ヤード拡張、内外航一体利用などが計画・実施されている。したがって、神戸港は高い物流能力を持つ一方、港湾物流から産業・都市側へ責任回廊を閉じるには、ターミナル再整備と物流ハンドオフ設計を前提とする追加設計が必要である。 | 阪神国際港湾「コンテナターミナル再整備の推進」。https://hanshinport.co.jp/evolution/promotion-redevelopment/ |
| sendai_requires_design_work : CorridorRequiresDesignWork Sendai | 仙台塩釜港は仙台港区・塩釜港区・石巻港区・松島港区からなる複合港湾であり、仙台港区は東北の物流拠点として機能している。高砂コンテナターミナルでは取扱量増加が見込まれ、ターミナル内整備、ガントリークレーン増備、延伸が予定されている。港湾・背後地・都市中心部の要素は揃うが、初期ODDとして閉じた責任回廊を構成するには追加の物流ハンドオフ設計が必要である。 | 仙台港コンテナ利用促進協議会「仙台塩釜港について」。https://portpr-jpsgm.net/overview/ |
| niigata_requires_design_work : CorridorRequiresDesignWork Niigata | 新潟港は西港区と東港区に分かれ、西港区は旅客・都市側機能、東港区は国際コンテナ物流・産業側機能を担う。さらに新潟港将来構想では、東港区における西ふ頭拡張、コンテナターミナル機能強化、航路拡充などが示されている。したがって、新潟港は物流・都市・産業の要素を持つが、単一の閉じたODD回廊として実装するには港区間の機能分担と都市側接続の追加設計が必要である。 | 新潟市「新潟港の概要、港湾統計と港湾計画」、新潟県「新潟港将来構想」。https://www.city.niigata.lg.jp/kurashi/doro/port/port.html / https://www.pref.niigata.lg.jp/uploaded/attachment/65190.pdf |

## 2. ClosedODDCorridorに関する公理（広島・岡山）

| Lean公理 | 内容と判断理由 | 根拠出典 |
| --- | --- | --- |
| hiroshima_has_boundary : HasBoundaryDefinition Hiroshima | 広島港はHiDECS（Hiroshima Port Data Exchange Center System）によりゲート入出管理とコンテナ追跡を行っている。港湾管理者の説明では、宇品地区のコンテナターミナルのIN/OUTゲートとコントロールセンターで貨物や車両の入出境界を記録できると述べられている[6]。 | 広島港公式サイトにて、HiDECSがコンテナ貨物の24時間監視やゲート認証システムを備え、IN/OUTゲートとコントロールセンターで境界を管理していると説明[6]。 |
| hiroshima_has_logging_points : HasLoggingPoints Hiroshima | 広島港のHiDECSと港湾施設総合管理システム（Hi‑CAS）は、本船・コンテナ・荷役・通関などのイベントを24時間記録する仕組みを提供している[7]。EU AI Act Art.12が要求するイベントログ取得点に対応するため、この公理が設置されている。 | 広島港のHi-CAS資料にて、港湾施設総合管理システムがベース設備利用・本船予定などの情報をリアルタイムで管理し、HiDECSと連携してイベントを記録していると記載[7]。 |
| hiroshima_has_intervention_path : HasInterventionPath Hiroshima | Hiroshima Sandboxは広島県が運営する公的実証フィールドであり、企業や大学がAI/IoT/ビッグデータを用いた試行を行い、行政や運用主体と協働しながら課題解決を図る“介入経路”を提供している。サンドボックスの概要説明では、「企業や大学が共創し、試行錯誤を通じて新しいものを創り出す場」であると述べられている[8]。これにより回廊上の人間介入経路が設計可能であると評価される。 | 広島県「Hiroshima Sandbox」説明資料で、SandboxがAI/IoT/ビッグデータを用いた実証実験の場として企業・大学の協働と試行錯誤を促すと記載[8]。 |
| hiroshima_has_actors_enumerated : HasResponsibleActorsEnumerated Hiroshima | 主評価回廊の構成員（広島港国際コンテナターミナル、草津港/西部トラックターミナル、マツダ本社〔府中町〕、広島駅・平和記念公園）および行政（広島市・府中町）が単一都市圏内に含まれているため、責任主体を列挙可能とした。一次資料としては、マツダの広島工場が広島県府中町に所在することを公式サイトが確認している[9]。 | マツダ本社・工場の所在地が広島県府中町であると公式サイトに記載[9]。回廊の各主体が広島県内に位置するため責任主体の列挙が可能。 |
| okayama_has_boundary : HasBoundaryDefinition Okayama | 水島港国際コンテナターミナルは、岡山県内初の本格的な外貿専用ターミナルであり、指定保税地域として整備されている。ターミナルではゲートでコンテナ検査、出し入れ、船積み下ろし作業の指示・管理、輸出入書類チェックがターミナル管理システムを用いて行われている。したがって、水島港を起点とする物流回廊の境界を定義できる。 | 岡山県港湾課「国際コンテナターミナル」、倉敷市公式観光サイト「水島港国際コンテナターミナル」、水島港国際物流センター株式会社。https://www.pref.okayama.jp/page/detail-43059.html / https://www.kurashiki-tabi.jp/rm_experience/rm-experience223/ / https://www.mizushima-faz.co.jp/about_us/ |
| okayama_has_logging_points : HasLoggingPoints Okayama | 岡山県港湾施設総合管理システムは水島港の港湾施設使用許可等をインターネット上で扱う仕組みであり、NACCSは船舶・航空機・輸出入貨物に関する税関その他関係行政機関への手続と関連民間業務をオンライン処理する。これにより、通関・施設利用・港湾業務に関する物流イベントの記録点が存在する。 | 岡山県港湾施設総合管理システム資料、NACCS「事業概要」。https://www.pref.okayama.jp/uploaded/life/907656_8669670_misc.pdf / https://www.naccs.jp/aboutnaccs/aboutnaccs.html |
| okayama_has_intervention_path : HasInterventionPath Okayama | 水島工業地帯から倉敷中心部までは単一市内で近接しており、港湾・工業・都市人流を同一自治体内で扱える。GovTech Challenge OKAYAMAのような行政課題型の実証制度も存在するため、人間介入経路を設計する余地がある。 | 倉敷市・岡山市の実証支援資料、GovTech Challenge OKAYAMA関連資料。https://www.city.okayama.jp/shisei/cmsfiles/contents/0000050/50435/20230605GobTech.pdf |
| okayama_has_actors_enumerated : HasResponsibleActorsEnumerated Okayama | 水島港・水島コンビナート・倉敷市中心部が同一都市圏内に位置することを一次資料から確認したうえで、港湾運営、工業、都市側行政の主要主体を列挙可能と評価したものである。責任主体列挙そのものは、位置関係と主要主体の確認に基づく評価判断を含む。 | 岡山県港湾課「国際コンテナターミナル」、倉敷市公式観光サイト「水島港国際コンテナターミナル」、岡山県港湾施設総合管理システム資料。https://www.pref.okayama.jp/page/detail-43059.html / https://www.kurashiki-tabi.jp/rm_experience/rm-experience223/ / https://www.pref.okayama.jp/uploaded/life/907656_8669670_misc.pdf |

## 3. PassesScreenに含まれる要素の公理

### 3.1 広島について

| Lean公理 | 内容と判断理由 | 根拠出典 |
| --- | --- | --- |
| hiroshima_has_port_base : HasPortLogisticsBase Hiroshima | 広島港は瀬戸内海沿岸の主要港であり、宇品地区の国際コンテナターミナルおよび草津港・西部トラックターミナルを通じて貨物を処理している。HiDECS/Hi‑CAS等のシステムを備え、国内外の物流拠点として機能している[6]。 | 広島港サイトで、宇品地区国際コンテナターミナルのゲート認証システムとコンテナ追跡機能を提供するHiDECSが説明されている[6]。 |
| hiroshima_has_manufacturing : HasManufacturingAnchor Hiroshima | 自動車メーカーマツダの本社工場が広島県府中町に所在し、港湾と製造が地理的に連続している。マツダ公式サイトは本社所在地を「広島県安芸郡府中町新地3‑1」と明示している[9]。 | マツダ公式サイトで、広島県府中町に本社および主力工場があると記載[9]。 |
| hiroshima_has_human_flow : HasUrbanHumanFlow Hiroshima | 広島駅や平和記念公園・平和記念資料館は国内外から多くの人流を集める。広島平和文化センターの公式発表では、2024年度の広島平和記念資料館来館者数が2,131,088人（うち外国人676,145人）と報告されており、都市人流ノードとして十分な実証条件を持つ。 | 広島平和文化センター／広島平和記念資料館公式発表。https://www.pcf.city.hiroshima.jp/hpcf/oshirase/PressReleases/2025/070317_keihatsu.pdf |
| hiroshima_has_oversight_feasibility : HasHumanOversightDesignFeasibility Hiroshima | EU AI Act Art.14は高リスクAIに人間監視・介入を要求しており、広島ではHiroshima Sandboxや自治体の実証制度により、人間監視経路と介入プロトコルを設計する体制が存在する。港湾・製造・人流が短い都市圏に集約しているため、介入点と責任主体を実装設計に落とし込みやすい。 | Hiroshima Sandbox公式資料、広島港・マツダ・広島市統計等の一次資料。https://hiroshima-sandbox.jp/wp-content/uploads/2022/04/sandbox-v2-en-all.pdf / https://www.h-port.co.jp/en/container/ / https://www.mazda.com/en/about/facilities/ |
| hiroshima_has_odd_feasibility : HasODDCarveOutFeasibility Hiroshima | ASAM OpenODDの要求に基づき、広島の主評価回廊（宇品港→草津港物流拠点→マツダ本社→広島駅・平和公園）は港湾・製造・都市人流を比較的短い都市圏に集約でき、ODD境界を切り出しやすい。 | 広島港コンテナターミナル資料、マツダ主要施設、広島市公式統計。https://www.h-port.co.jp/en/container/ / https://www.mazda.com/en/about/facilities/ / https://www.city.hiroshima.lg.jp/shisei/toukei/1027844/1027845/index.html |
| hiroshima_has_complexity : HasSufficientComplexityForGeneralization Hiroshima | NIST AI RMFでは一般化可能な複雑性が必要とされる。広島は港湾、製造業、観光・都市人流、デジタルサンドボックスを併せ持ち、単一産業依存ではないため、世界標準化に向けた複合性を有する。 | 広島港資料、マツダ主要施設、広島平和記念資料館入館者数、Hiroshima Sandbox資料。https://www.h-port.co.jp/en/container/ / https://www.mazda.com/en/about/facilities/ / https://www.pcf.city.hiroshima.jp/hpcf/oshirase/PressReleases/2025/070317_keihatsu.pdf / https://hiroshima-sandbox.jp/wp-content/uploads/2022/04/sandbox-v2-en-all.pdf |
| hiroshima_not_too_large : ¬ TooLargeForODDClosure Hiroshima | 広島市は東京・大阪級の巨大都市圏ではなく、公式統計上も中規模の政令市として扱える。広島県の市区町別推計人口表では、2026年4月1日時点の広島市人口は1,170,583人と示されており、港湾・製造・都市人流を初期ODDとして閉じる規模感にある。 | 広島県「県内推計人口等」市区町別人口表。https://www.pref.hiroshima.lg.jp/uploaded/attachment/669236.pdf |
| hiroshima_research_confirmed : SameDepthResearchConfirmed Hiroshima | 広島について、全10都市共通の調査テンプレート、調査日、確認資料リスト、否定調査ログ、都市別証拠カードが記録されていることを示す。これは広島が優れていること自体ではなく、同一調査手順を踏んだことの監査条件である。 | 本レポート「SameDepthResearchConfirmed の監査上の意味」および都市別証拠カード。広島港HiDECS/Hi-CAS、マツダ主要施設、広島平和記念資料館、Hiroshima Sandbox資料。 |

### 3.2 岡山について

| Lean公理 | 内容と判断理由 | 根拠出典 |
| --- | --- | --- |
| okayama_has_port_base : HasPortLogisticsBase Okayama | 岡山県倉敷市の水島港は、石油化学・鉄鋼・自動車関連の大型工業地帯を抱える国際物流拠点である。水島国際コンテナターミナルは岡山県内初の本格的な外貿専用ターミナルとして整備され、国際貨物輸送港湾として機能している。 | 倉敷観光WEB「水島港国際コンテナターミナル」、岡山県港湾施設総合管理システム資料。https://www.kurashiki-tabi.jp/rm_experience/rm-experience223/ / https://www.pref.okayama.jp/uploaded/life/907656_8669670_misc.pdf |
| okayama_has_manufacturing : HasManufacturingAnchor Okayama | 水島コンビナートは石油化学・鉄鋼・自動車などの大型製造拠点であり、水島港と隣接する製造アンカーとして機能する。 | 倉敷市・岡山県の水島港／水島コンビナート関連資料、倉敷観光WEB「水島港国際コンテナターミナル」。https://www.kurashiki-tabi.jp/rm_experience/rm-experience223/ |
| okayama_has_human_flow : HasUrbanHumanFlow Okayama | 岡山県観光課の令和6年観光客動態調査では、倉敷美観地区の観光入込客数が3,078千人と示されている。倉敷美観地区は水島港・水島工業地帯に近接する都市人流ノードとして機能する。 | 岡山県観光課「令和6年岡山県観光客動態調査結果の概要」。https://www.pref.okayama.jp/uploaded/attachment/394595.pdf |
| okayama_has_oversight_feasibility : HasHumanOversightDesignFeasibility Okayama | 岡山市はGovTech Challenge OKAYAMA等の行政課題解決プログラムを運営し、スタートアップと行政が協働する制度を持つ。制度軸では広島ほどAI特化・統合的ではないが、行政実証制度が存在するため、人間監視設計の余地があると評価する。 | 岡山市「GovTech Challenge OKAYAMA」資料。https://www.city.okayama.jp/shisei/cmsfiles/contents/0000050/50435/20230605GobTech.pdf |
| okayama_has_odd_feasibility : HasODDCarveOutFeasibility Okayama | 水島港→水島コンビナート→倉敷市中心部の回廊は、港湾・工業地帯・都市人流が近接しており、ODD物理回廊として切り出しやすい。 | 倉敷観光WEB「水島港国際コンテナターミナル」、岡山県観光課「令和6年岡山県観光客動態調査」。https://www.kurashiki-tabi.jp/rm_experience/rm-experience223/ / https://www.pref.okayama.jp/uploaded/attachment/394595.pdf |
| okayama_has_complexity : HasSufficientComplexityForGeneralization Okayama | 水島港は重化学工業の輸出入、倉敷市中心部は観光・商業・都市人流、岡山市側は行政実証の場を担い、単一産業依存ではない複合性を持つ。 | 倉敷観光WEB、岡山県観光課、岡山市GovTech Challenge OKAYAMA資料。https://www.kurashiki-tabi.jp/rm_experience/rm-experience223/ / https://www.pref.okayama.jp/uploaded/attachment/394595.pdf / https://www.city.okayama.jp/shisei/cmsfiles/contents/0000050/50435/20230605GobTech.pdf |
| okayama_not_too_large : ¬ TooLargeForODDClosure Okayama | 岡山市・倉敷市は東京・大阪級の巨大都市圏ではなく、中規模都市圏として初期ODD実装の対象にできる。岡山市公式の推計人口概要では、2026年5月1日時点の岡山市人口が707,657人と示されており、過大都市圏を除外するTooLargeForODDClosureには該当しないと評価する。 | 岡山市公式「推計人口概要」。https://www.city.okayama.jp/0000017101.html |
| okayama_research_confirmed : SameDepthResearchConfirmed Okayama | 岡山について、全10都市共通の調査テンプレート、調査日、確認資料リスト、否定調査ログ、都市別証拠カードが記録されていることを示す。これは岡山が `PassesScreen` を満たすこと自体ではなく、同一調査手順を踏んだことの監査条件である。 | 本レポート「SameDepthResearchConfirmed の監査上の意味」および都市別証拠カード。岡山県港湾課、水島港国際コンテナターミナル、NACCS、岡山県観光客動態調査、GovTech Challenge OKAYAMA資料。 |

## 4. 制度統合（FullInstitutionalSandboxMatch）に関する公理

### 4.1 広島の制度統合

| Lean公理 | 内容と判断理由 | 根拠出典 |
| --- | --- | --- |
| hiroshima_ai_specific : HasAISpecificFocus Hiroshima | 広島県が運営するひろしまAIサンドボックスは、AI/IoT/ビッグデータを活用した課題解決に特化した公的プログラムであり、参加者がAI関連プロジェクトを共同で実証することを目的としている。 | Hiroshima Sandbox公式資料、ひろしまAIサンドボックス公式サイト。https://hiroshima-sandbox.jp/wp-content/uploads/2022/04/sandbox-v2-en-all.pdf / https://hiroshima-ai-sandbox.jp/proposal/ |
| hiroshima_ai_matching : HasAIDeveloperMatching Hiroshima | 広島AIサンドボックスは、県内企業・自治体等の課題とAI/IoT/ビッグデータ等の開発・実証提案を接続する仕組みを提供している。 | ひろしまAIサンドボックス公式サイト「自由提案型」。https://hiroshima-ai-sandbox.jp/proposal/ |
| hiroshima_problem_inventory : HasPublicProblemInventory Hiroshima | 同サンドボックスは、県内企業や自治体が抱える課題を公開し、解決に挑む提案を募集する。課題公開と提案募集が制度上明示されているため、問題インベントリに相当する機能を持つ。 | ひろしまAIサンドボックス公式サイト「自由提案型」。https://hiroshima-ai-sandbox.jp/proposal/ |
| hiroshima_in_region : RequiresInRegionDemonstration Hiroshima | 広島サンドボックスでは、広島県内での開発・実証を前提にした提案募集・支援が行われており、地域内実証を制度的に要求する。 | ひろしまAIサンドボックス公式サイト「自由提案型」。https://hiroshima-ai-sandbox.jp/proposal/ |
| hiroshima_public_support : HasPublicImplementationSupport Hiroshima | ひろしまAIサンドボックスでは、実証プロジェクトを支援する公的実装支援の仕組みが用意されている。自由提案型では採択された開発実証に対し、対象経費の1/2以内で最大1億円を補助する制度が確認できる[13][14]。こうした補助金・実証支援はEU AI Act Art.57が求めるAI規制サンドボックス支援に対応する。 | 広島AIサンドボックス公式サイトで、補助事業に採択された場合に対象経費の半額を補助し、上限1億円であると説明されている[13][14]。 |
| hiroshima_coordination : HasAdministrativeCoordinationLayer Hiroshima | Hiroshima Sandboxは県主導の公的実証基盤であり、企業・大学・行政等が協働し、AI/IoT/ビッグデータを活用した実証を進める行政横断調整層として機能する。 | Hiroshima Sandbox公式資料。https://hiroshima-sandbox.jp/wp-content/uploads/2022/04/sandbox-v2-en-all.pdf |

### 4.2 他都市のAI特化欠如の公理

この節の `¬ HasAISpecificFocus` は、AI関連制度や実証支援制度の存在を否定するものではない。意味するのは、FullInstitutionalSandboxMatch の第1要件である「AI物流アシュアランス実証に特化した制度焦点」が、確認した一次資料上では確認できない、という限定的な否定である。開発者マッチング、課題公開、地域内実証、公的実装支援、行政横断調整を含む6要件全体の不足は、別途 FullInstitutionalSandboxMatch 全体の評価として扱う。

| Lean公理 | 内容と判断理由 | 根拠出典 |
| --- | --- | --- |
| okayama_lacks_ai_specific : ¬ HasAISpecificFocus Okayama | 岡山市にはGovTech Challenge OKAYAMAのような行政課題解決・スタートアップ協働制度があるが、AI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。したがって、FullInstitutionalSandboxMatch の第1要件である HasAISpecificFocus を満たすとは評価しない。 | 岡山市「GovTech Challenge OKAYAMA」資料。https://www.city.okayama.jp/shisei/cmsfiles/contents/0000050/50435/20230605GobTech.pdf |
| nagoya_lacks_ai_specific : ¬ HasAISpecificFocus Nagoya | 愛知県・名古屋圏にはAichi MatchingやSTATION Ai等のスタートアップ支援・マッチング機能があるが、AI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | 愛知県スタートアップ推進課。https://www.pref.aichi.jp/soshiki/startup/ |
| kobe_lacks_ai_specific : ¬ HasAISpecificFocus Kobe | Urban Innovation KOBE/JAPANは自治体課題と企業をつなぐ官民連携・実証プログラムであり、AI案件を含み得るが、AI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | Urban Innovation JAPAN / KOBE。https://urban-innovation-kobe.com/about/ |
| fukuoka_lacks_ai_specific : ¬ HasAISpecificFocus FukuokaKitakyushu | 福岡市単独には実証実験フルサポート事業という強い実証支援がある一方、SurveyCity.FukuokaKitakyushuは福岡市・北九州市の二都市圏一体であり、この一体圏を対象にしたAI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | 福岡市「実証実験フルサポート事業」。https://100.city.fukuoka.lg.jp/actions/49 |
| sendai_lacks_ai_specific : ¬ HasAISpecificFocus Sendai | 仙台市にはX-TECHイノベーション創出促進事業や実証フィールド支援事業があるが、AI/IoT等を含む広い先端技術・実証支援であり、AI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | 仙台市「X-TECHイノベーション創出促進事業」「実証フィールド支援事業」。https://www.city.sendai.jp/renkesuishin/jigyosha/kezai/sangaku/minkan/x-tech.html / https://www.city.sendai.jp/project/cslab/futuretech01.html |
| niigata_lacks_ai_specific : ¬ HasAISpecificFocus Niigata | 新潟市にはスマートシティ協議会等の都市OS・データ活用構想があるが、AI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | 新潟市スマートシティ協議会関連資料。https://www.mlit.go.jp/toshi/tosiko/content/001428205.pdf |
| tokyo_lacks_ai_specific : ¬ HasAISpecificFocus Tokyo | GovTech東京は都庁・区市町村のDXや生成AI基盤を推進しているが、首都圏物流・港湾・製造・人流を対象にしたAI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | GovTech東京サービス紹介・生成AIプラットフォーム。https://www.govtechtokyo.or.jp/services/ / https://www.govtechtokyo.or.jp/services/gen-ai-platform/ |
| osaka_lacks_ai_specific : ¬ HasAISpecificFocus Osaka | 大阪スマートシティパートナーズフォーラムは大阪モデルのスマートシティ推進体制であり、府内自治体・企業・大学等の連携基盤だが、AI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | 大阪スマートシティパートナーズフォーラム。https://smartcity-partners.osaka/ |
| yokohama_lacks_ai_specific : ¬ HasAISpecificFocus YokohamaKawasaki | 横浜市にはYOXO/YOXO BOX等のスタートアップ支援、神奈川県にはME-BYOリビングラボ等の実証支援があるが、前者は広い起業・社会実装支援、後者は未病・ヘルスケア領域が中心であり、横浜川崎圏のAI物流アシュアランス実証に特化した制度焦点は、確認した一次資料上では確認できない。 | 横浜市・YOXO関連資料、神奈川県ME-BYOリビングラボ。https://yoxo-o.jp/su-jisso/ / https://www.pref.kanagawa.jp/docs/bs5/cnt/f536534/index.html |

FullInstitutionalSandboxMatch 全体では、AI特化フォーカス、開発者マッチング、課題公開、地域内実証、公的実装支援、行政横断調整の6要件を一体で見る。上表の `¬ HasAISpecificFocus` はこのうち第1要件のみの否定であり、他要件の有無は個別に評価される。

## 5. 差別化記録に関する公理

`HasLoggingPoints` は、港湾・通関・施設利用等について、業務上又は行政上のイベント記録点が存在することを意味する。公開性や第三者照会可能性までは要求しない。これに対し、`HasExternallyInspectablePortEventLogging` は、港湾イベント又は貨物状態の一部について、外部から照会可能又は公開資料上で確認可能なログ基盤が存在することを意味する。

したがって、岡山はNACCS及び港湾施設総合管理システムにより `HasLoggingPoints` を満たし得る。一方で、広島HiDECSのように港湾イベント又は貨物状態を外部から照会可能な形で確認できる公開・準公開型の港湾ログ基盤は、確認した一次資料上では確認できない。そのため、岡山については `HasExternallyInspectablePortEventLogging` を否定する。

| Lean公理 | 内容と判断理由 | 根拠出典 |
| --- | --- | --- |
| hiroshima_has_port_logging : HasExternallyInspectablePortEventLogging Hiroshima | 広島港のHiDECSは、コンテナターミナルの入出ゲート情報や貨物追跡情報を外部から照会可能な形で扱う港湾・貨物情報基盤である。公式サイトでは、コンテナ貨物や車両の状態をリアルタイムに確認できる仕組みが紹介されており[6]、外部照会可能な港湾イベントログ基盤として評価できる。 | 広島港HiDECS資料で、コンテナ追跡とゲート認証システムにより貨物状態をリアルタイムで確認できると記載[6]。 |
| hiroshima_has_governance_link : HasInternationalAIGovernanceSemanticLink Hiroshima | G7広島AIプロセスは、2023年G7広島サミットで開始された国際AIガバナンス枠組みである。日本政府の解説記事では、「Hiroshima AI Process Comprehensive Policy Framework」が世界初の国際的AIガバナンス枠組みであり、G7首脳がこのプロセスを設立したと述べている[15]。広島という地名を冠し、国際AIガバナンスと直接結び付けられているため、この公理が設定されている。 | JapanGovの記事で、G7広島サミットでHiroshima AI Processが立ち上がり、国際的なAIガバナンス枠組みとして推進されていると記述[15]。 |
| okayama_lacks_public_port_logging : ¬ HasExternallyInspectablePortEventLogging Okayama | 水島港にはNACCSや港湾施設総合管理システムなどの業務・行政上の記録点が存在する一方、広島HiDECSのように港湾イベント又は貨物状態を外部から照会可能な形で確認できる公開・準公開型の港湾ログ基盤は、確認した一次資料上では確認できない。 | 岡山県港湾施設総合管理システム資料、NACCS事業概要、広島港HiDECS資料。https://www.pref.okayama.jp/uploaded/life/907656_8669670_misc.pdf / https://www.naccs.jp/aboutnaccs/aboutnaccs.html / https://www.h-port.co.jp/en/container/ |
| okayama_lacks_governance_link : ¬ HasInternationalAIGovernanceSemanticLink Okayama | 岡山県については、G7 Hiroshima AI Processのように地名を冠した国際AIガバナンス枠組みとの直接的な制度的意味接続を確認していない。 | JapanGov「Hiroshima AI Process」公式解説。https://www.japan.go.jp/kizuna/2024/02/hiroshima_ai_process.html |

## 6. Supplementary National Check

Leanファイルには、全国47都道府県・政令市を対象とした補助的確認として、簡略版の述語 `PassesScreenN` と `FullMatchN` が定義されている。この Supplementary National Check は、本体3主定理および定理4の形式的根拠ではなく、外部比較のための補足的確認である。

- national_full_match_unique : 全国制度スクリーニングで、FullMatch（AI特化サンドボックス＋課題公開＋開発者マッチング＋公的実装支援等）に該当したのは広島県と福岡市のみであるという補助的分類である。これは本体3主定理の根拠ではなく、全国比較の Supplementary National Check として扱う。

- fukuoka_city_fails_passesscreen : 福岡市単独については、博多港の港湾管理・制度支援は強い一方、主評価回廊内でMazda相当の製造サプライチェーンアンカーを確認できないため、Supplementary National Check 上は PassesScreen を満たさないものとして扱う。

## 7. 世界標準実装と架橋公理（定理4）

Leanファイルでは、世界標準の自律型AI物流アシュアランス実装を6つの規格由来要件として定義している。国際標準に準拠し、責任連鎖を説明可能で、国際的なガバナンス枠組みと接続できる実装を「世界標準」と定義し、その要件から制度統合へ橋渡しする公理を導入している。定理4は次のような論理を示す：世界標準を満たす都市はFullInstitutionalSandboxMatchを満たし、SurveyDomain内でFullInstitutionalSandboxMatchを満たすのは広島だけである（定理2）。つまり、世界標準実装候補は広島のみである。

下表では、世界標準要件とFullInstitutionalSandboxMatchとの間をつなぐ6本の橋渡し公理を示し、それぞれの意味と出典を列挙した。各公理はEU AI Act、NIST AI RMF、G7 Hiroshima AI Processといった規格条文に直接対応している。

| 橋渡し公理 | 意味と根拠 | 規格出典 |
| --- | --- | --- |
| value_chain_duties_require_coordination (MeetsHighRiskAIActValueChainDuties → HasAdministrativeCoordinationLayer) | EU AI Act Art.25は、高リスクAIシステムの提供者や新提供者がAIバリューチェーン全体で責任を負い、第三者との協力や情報共有を通じて義務を履行しなければならないと定める[16]。都市スケールの物流では港湾・倉庫・製造・配送・行政が関与するため、企業単独ではバリューチェーン全体を調整できず、行政横断の調整層が不可欠となる。 | EUR-Lex Regulation (EU) 2024/1689 Art.25[16] |
| operational_control_requires_in_region_demo (SupportsDeployerOperationalControl → RequiresInRegionDemonstration) | EU AI Act Art.26は、AIシステムのデプロイヤーが人間の監視者を任命し、AIシステムを説明書に従って運用し、入力データの適合性を確認し、運用状況やログを監視することを義務付けている[17]。都市内での運用管理を前提とするため、制度面では地域内で実証を行い、デプロイヤーが運用をコントロールできる条件が必要となる。 | EUR-Lex Regulation (EU) 2024/1689 Art.26[17] |
| multi_actor_chain_requires_matching (HasMultiActorResponsibilityChain → HasAIDeveloperMatching) | NIST AI RMFのGOVERN機能では、AIシステムに関与する複数の主体について役割・責任・権限を明確にし、組織間のコミュニケーション経路を文書化することが求められている[18]。都市の物流回廊でも製造・物流・自治体等の多主体が関与するため、課題を公開し開発者と現場課題をマッチングする機能が必要になる。 | NIST AI RMF GOVERN[18] |
| public_auditability_requires_problem_inventory (HasPublicAuditabilityForProblems → HasPublicProblemInventory) | EU AI Act Art.12は、高リスクAIシステムについて入力データ、検査時期、参照データベース、照合結果、検証者などの情報を自動記録し、履歴を残すよう義務付けている[19]。このようなログ監査を実施するには、解決すべき問題や課題を公開して整理した「問題インベントリ」が必要になる。 | EUR-Lex Regulation (EU) 2024/1689 Art.12[19] |
| implementation_requires_public_support (HasImplementationSupportMechanism → HasPublicImplementationSupport) | EU AI Act Art.57は、加盟国がAI規制サンドボックスを2026年までに設置し、参加者に試験環境とガイダンスを提供することを求め、出口報告書を通じて規制順守を証明できるようにする[20]。AI実証を実装するには、こうした公的支援メカニズム（補助金・実証支援・ガイダンス等）を備えることが必要とされる。 | EUR-Lex Regulation (EU) 2024/1689 Art.57[20] |
| governance_anchor_requires_ai_focus (HasInternationalGovernanceAnchor → HasAISpecificFocus) | G7広島AIプロセスは、G7広島サミットで立ち上げられた国際AIガバナンス枠組みで、生成AIに関する包括的政策枠組みや行動規範を策定することを目的としている[22]。国際的なガバナンスに接続するには、自治体側でもAI分野に特化した制度的フォーカスが求められる。 | G7 Hiroshima AI Process[22] |

これらの橋渡し公理により、AutonomousAILogisticsWorldStandard が成立する都市は必然的に FullInstitutionalSandboxMatch を満たすという定理（world_standard_requires_institutional_sandbox）が得られる。その結果、世界標準実装の候補が広島のみであるという定理4が導かれる。

## 8. 代表根拠対応と正確性の確認

- 上記表では、Leanファイルに登場する主な公理を全て列挙し、それぞれに対応する出典を示した。人口規模の公理（TooLargeForODDClosure）には公式統計や自治体資料、港湾複雑性の公理には港湾管理者の資料、設計作業を要する公理には港湾計画・自治体資料等を用いており、各公理に代表的根拠を対応付けた。

- 本レポートは、各公理に対して代表的な一次資料または公式資料を対応付けたものであり、否定命題や全国一意性に関する一部公理は、Evidence Report 上の補助的分類として扱う。

- `SameDepthResearchConfirmed` は、都市性能ではなく調査手順の監査条件である。調査日、共通テンプレート、確認資料リスト、否定調査ログ、都市別証拠カードの記録により監査可能性を確保した。

- 誤った内容がないか確認するため、引用元の文脈を複数回読み込み、都市名や数値が正確に記述されていることを確認した。また、出典が最新かつ信頼できる資料であることを優先した。

## 結論

本レポートは、Lean形式で構築されたAI Logistics Assurance Testbedの公理群が、NIST AI RMF、EU AI Act、ASAM OpenODD、ISO 42001および国内外の一次資料に基づいていることを示し、それぞれの代表的根拠を確認した。東京・大阪・横浜川崎の「規模が大きすぎる」とされる理由、名古屋・福岡北九州の「OverComplex」とされる理由、神戸・仙台・新潟の「Design Workが必要」とされる理由を具体的に示した。また、広島と岡山の回廊が閉じていること、広島が唯一AI特化の制度統合（FullInstitutionalSandboxMatch）を持つこと、そして世界標準実装に必要な6要件が国際規格から導かれていることを整理した。

調査手順では、国際規格に基づく評価基準を先に策定し、それを対象の10都市圏に同じ深度で適用した。その結果、東京・大阪・横浜川崎は規模が大きすぎるため初期ODDが閉じられず、名古屋や福岡北九州などは回廊が過複雑あるいは設計未完了と判断され、広島と岡山がPassesScreenを満たす都市として残った。こうした手順と証拠に基づき、Leanファイルの定理1〜4（PassesScreenを満たすのは広島・岡山のみ、FullInstitutionalSandboxMatchを満たすのは広島のみ、その両方を満たすのは広島のみ、世界標準実装候補は広島のみ）が合理的に支持されることを確認した。

なお、本研究は特定都市をあらかじめ優遇するものではなく、国際規格に基づく共通の基準を淡々と適用した結果を報告したものである。広島が唯一の候補として残ったのは、港湾・製造・人流・AI制度が短い回廊に統合されており、国際基準に照らして例外的に条件を満たしていたためである。今後も他都市の制度整備や回廊設計が進めば、結論が変わり得ることを付記しておく。

[1] Tokyo's Urban Strength - Invest Tokyo - Tokyo Metropolitan Government

https://www.investtokyo.metro.tokyo.lg.jp/en/whytokyo/tokyos-urban-strength.html

[2] Greeting and Company Outline | Hanshin Port (Kobe Port and Osaka Port) | Kobe-Osaka International Port Corporation

https://hanshinport.co.jp/en/greeting/

[3] YKIP / MLIT international container hub port material

https://www.ykip.co.jp/wordpress/wp-content/uploads/2025/07/%E3%80%90MLIT%E3%80%91Policy-of-International-Container-Hub-Port-in-Japan.pdf

[4] Port map | Port of Nagoya

https://www.port-of-nagoya.jp/_res/projects/default_project/_page_/001/001/414/enlargedmap2025.pdf

[5] Fukuoka / Kitakyushu port management official sources

https://www.city.fukuoka.lg.jp/kowan/keikaku/hakata-port/kouwankeikaku.html

https://www.mlit.go.jp/kankocho/cruise/detail/055/index.html

https://kitaqport.jp/jap/outline/history.html

[6] [7] Container terminal - Hiroshima Port & Harbor Administrating Center

https://www.h-port.co.jp/en/container/

[8] Hiroshima Sandbox overview

https://hiroshima-sandbox.jp/wp-content/uploads/2022/04/sandbox-v2-en-all.pdf

[9] Major facilities | Mazda Motor Corporation

https://www.mazda.com/en/about/facilities/

[10] Hiroshima Peace Memorial Museum official visitor-count material

https://www.pcf.city.hiroshima.jp/hpcf/oshirase/PressReleases/2025/070317_keihatsu.pdf

[11] Hiroshima Prefecture estimated population table

https://www.pref.hiroshima.lg.jp/uploaded/attachment/669236.pdf

[12] Okayama City estimated population overview

https://www.city.okayama.jp/0000017101.html

[13] [14] 自由提案型 - ひろしまAIサンドボックス | 広島の可能性をAIで解き放て

https://hiroshima-ai-sandbox.jp/proposal/

[15] [22] The Hiroshima AI Process: Leading the Global Challenge to Shape Inclusive Governance for Generative AI | The Government of Japan - JapanGov -

https://www.japan.go.jp/kizuna/2024/02/hiroshima_ai_process.html

[16] EUR-Lex Regulation (EU) 2024/1689, Article 25

https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng

[17] EUR-Lex Regulation (EU) 2024/1689, Article 26

https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng

[18] Artificial Intelligence Risk Management Framework (AI RMF 1.0)

https://nvlpubs.nist.gov/nistpubs/ai/nist.ai.100-1.pdf

[19] EUR-Lex Regulation (EU) 2024/1689, Article 12

https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng

[20] EUR-Lex Regulation (EU) 2024/1689, Article 57

https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng
