/-!
# 自律型AI物流アシュアランス実験場
# Autonomous AI Logistics Assurance Testbed

## このファイルが証明する3定理

### 定理1: screening_narrows_to_two
SurveyDomainに共通テンプレートを適用すると、
通過する都市は広島・岡山の2都市圏に絞られる。

### 定理2: hiroshima_unique_full_institutional_sandbox
SurveyDomain内で、FullInstitutionalSandboxMatchを
満たすのは広島のみ。

### 定理3: hiroshima_uniquely_satisfies_all_conditions
定理1（→2都市）と定理2（→広島のみ）の真の交差。
PassesScreen ∧ FullInstitutionalSandboxMatch を
同時に満たすのは広島のみ。証明は両定理を実際に使用する。

## ClosedODDCorridorをPassesScreenに含める理由

PassesScreenの条件は2種類で構成される：

【規格由来条件】
ASAM OpenODD・NIST AI RMF・EU AI Act・ISO 42001 から
比較的直接に導ける条件（境界定義可能性・ログ取得点・
人間監視設計可能性・製造ハンドオフ等）。

【事前登録した即時実装要件】
EU AI Act等の適用段階を見据えた初期実装比較において、
（ASAM OpenODD 1.0.0 は2025年4月3日公開）
「追加設計があれば閉じられる（DesignWork）」ではなく
「現時点で閉じている（ClosedODDCorridor）」を
採用することは研究設計上の合理的判断である。

なお30km/2時間等の地理的閾値は、ASAM OpenODDが
直接規定するものではなく事前登録ヒューリスティックである。

この判断は都市を見た後に変更していない。
DesignWork都市の脱落は「広島を有利にするため」ではなく、
「初期実装比較として事前登録した即時性要件のため」である。

## ClosedODDCorridorの監査可能性

ClosedODDCorridorは4つの規格由来サブ述語の合成として定義する。
これにより「閉じている」の判定根拠が外部から監査可能になる。

## 脱落都市の理由分類

- 東京・大阪・横浜川崎：TooLargeForODDClosure
- 名古屋・福岡北九州：OverComplexForInitialODD
  （主物流ゲートが飛島村/二都市圏で地理的閉路が困難）
- 神戸・仙台・新潟：CorridorRequiresDesignWork
  （閉じる可能性はあるが現時点では未設計）

## 適用範囲と限界 / Scope and Limitations

本ファイルは、事前に定義した SurveyDomain に対し、
スクリーニング条件および制度統合条件を形式化するものである。
OpenODD形式ファイル、現場実装設計、運用ログ基盤の実装そのものは
本ファイルの対象外である。

## 参照規格・出典

- ASAM OpenODD 1.0.0:
    https://www.asam.net/standards/detail/openodd/
- NIST AI RMF 1.0:
    https://airc.nist.gov/AI_RMF_Knowledge_Base/AI_RMF
- EU AI Act (Regulation EU 2024/1689), Art.12, 14:
    https://eur-lex.europa.eu/eli/reg/2024/1689/oj/eng
- ISO/IEC 42001:2023:
    https://www.iso.org/standard/42001
- G7 Hiroshima AI Process:
    https://www.japan.go.jp/kizuna/2024/02/hiroshima_ai_process.html
-/

namespace AutonomousAILogisticsAssuranceTestbed

/-! ## SurveyDomain: 調査対象10都市圏 -/

inductive SurveyCity where
  | Hiroshima          -- 広島市・広島県
  | Nagoya             -- 名古屋市・愛知県
  | Kobe               -- 神戸市・兵庫県
  | FukuokaKitakyushu  -- 福岡市・北九州市圏
  | Okayama            -- 岡山市・水島港圏・倉敷市
  | Sendai             -- 仙台市・宮城県
  | Niigata            -- 新潟市・新潟県
  | Tokyo              -- 東京都（首都圏）
  | Osaka              -- 大阪府（阪神圏）
  | YokohamaKawasaki   -- 横浜市・川崎市（京浜圏）
  deriving DecidableEq, Repr

/-!
## 第1層: スクリーニング述語
規格由来の必要条件。都市を見る前に定義。
-/

-- 港湾・物流基盤（NIST AI RMF Map）
opaque HasPortLogisticsBase : SurveyCity → Prop
-- 製造・サプライチェーンアンカー（ISO 42001 トレーサビリティ）
opaque HasManufacturingAnchor : SurveyCity → Prop
-- 都市人流・観光との交差（EU AI Act Art.14 人間監視の現実的設計）
opaque HasUrbanHumanFlow : SurveyCity → Prop
-- 人間監視経路の設計可能性（EU AI Act Art.14 直接由来）
opaque HasHumanOversightDesignFeasibility : SurveyCity → Prop
-- ODD切り出し可能性（ASAM OpenODD 直接由来）
opaque HasODDCarveOutFeasibility : SurveyCity → Prop
-- 世界標準化に必要な複合性（NIST AI RMF Map）
opaque HasSufficientComplexityForGeneralization : SurveyCity → Prop
-- 同一深度調査完了（調査手順の監査条件）
-- 都市の性能を表す述語ではなく、SurveyDomain全体に対して
-- 同じ調査プロトコルを適用したことを表す。
opaque SurveyProtocolFixedBeforeEvaluation : Prop
opaque HasCommonSurveyTemplateApplied : SurveyCity → Prop
opaque HasSurveyDateRecorded : SurveyCity → Prop
opaque HasSourceListRecorded : SurveyCity → Prop
opaque HasNegativeSearchLogRecorded : SurveyCity → Prop
opaque HasCityEvidenceCardRecorded : SurveyCity → Prop

def SameDepthResearchConfirmed (c : SurveyCity) : Prop :=
  SurveyProtocolFixedBeforeEvaluation ∧
  HasCommonSurveyTemplateApplied c ∧
  HasSurveyDateRecorded c ∧
  HasSourceListRecorded c ∧
  HasNegativeSearchLogRecorded c ∧
  HasCityEvidenceCardRecorded c
-- 初期統制実験場として大きすぎる（ASAM OpenODD + NIST AI RMF）
opaque TooLargeForODDClosure : SurveyCity → Prop

/-!
## ClosedODDCorridorの4サブ述語
「現時点で閉じている」を監査可能に分解する。
各述語は規格から比較的直接に導ける。
-/

-- 回廊境界を記述できる
-- ASAM OpenODD: include/exclude条件として
-- 回廊の入口・出口・除外エリアを書けること
opaque HasBoundaryDefinition : SurveyCity → Prop

-- ログ取得点が存在する
-- EU AI Act Art.12: 回廊の境界点で
-- イベントログを自動取得できること
opaque HasLoggingPoints : SurveyCity → Prop

-- 人間介入経路が設計できる
-- EU AI Act Art.14: 回廊上に人間監視・停止・
-- 切り戻し経路を設計できること
opaque HasInterventionPath : SurveyCity → Prop

-- 責任主体を列挙できる
-- NIST AI RMF GOVERN: 回廊内の全責任主体と
-- ハンドオフ経路を列挙できること
opaque HasResponsibleActorsEnumerated : SurveyCity → Prop

-- ClosedODDCorridor = 4サブ述語の合成（def として定義）
-- opaque ではなく def にすることで、
-- 「閉じている」の根拠が4条件に還元され監査可能になる
def ClosedODDCorridor (c : SurveyCity) : Prop :=
  HasBoundaryDefinition c ∧
  HasLoggingPoints c ∧
  HasInterventionPath c ∧
  HasResponsibleActorsEnumerated c

-- 回廊は過複雑（主要物流ゲートが多管轄・広域にわたる）
opaque OverComplexForInitialODD : SurveyCity → Prop
-- 回廊は設計作業を要する（閉じる可能性はあるが現時点未設計）
opaque CorridorRequiresDesignWork : SurveyCity → Prop

/-! ## スクリーニング合成述語 -/

-- ClosedODDCorridorを含む完全スクリーニング
-- 理由：EU AI Act等の適用段階を見据えた初期実装比較のため、
--       DesignWorkではなくClosedを採用（事前登録判断）。
def PassesScreen (c : SurveyCity) : Prop :=
  HasPortLogisticsBase c ∧
  HasManufacturingAnchor c ∧
  HasUrbanHumanFlow c ∧
  HasHumanOversightDesignFeasibility c ∧
  HasODDCarveOutFeasibility c ∧
  HasSufficientComplexityForGeneralization c ∧
  ClosedODDCorridor c ∧
  ¬ TooLargeForODDClosure c ∧
  SameDepthResearchConfirmed c

/-!
## 第2層: 制度統合述語
NIST AI RMF GOVERN/MAP + EU AI Act Art.12/14 +
ASAM OpenODD を自治体制度へ翻訳したもの。
-/

-- AI物流アシュアランス実証に特化した制度焦点
-- 汎用DX・スマートシティ・スタートアップ支援制度とは区別する。
opaque HasAISpecificFocus : SurveyCity → Prop
-- AI開発者と地域課題のマッチング機能
opaque HasAIDeveloperMatching : SurveyCity → Prop
-- 企業・自治体課題の公開リスト
opaque HasPublicProblemInventory : SurveyCity → Prop
-- 地域内実証の制度的要件
opaque RequiresInRegionDemonstration : SurveyCity → Prop
-- AI実証への公的実装支援
-- （補助金・実証支援等を含む広義の支援）
opaque HasPublicImplementationSupport : SurveyCity → Prop
-- 行政横断調整層
opaque HasAdministrativeCoordinationLayer : SurveyCity → Prop

-- 完全制度統合（6要件すべて満たす）
def FullInstitutionalSandboxMatch (c : SurveyCity) : Prop :=
  HasAISpecificFocus c ∧
  HasAIDeveloperMatching c ∧
  HasPublicProblemInventory c ∧
  RequiresInRegionDemonstration c ∧
  HasPublicImplementationSupport c ∧
  HasAdministrativeCoordinationLayer c

/-!
## 除外論理
TooLargeForODDClosure はPassesScreenの内部に
¬ TooLargeForODDClosure として含まれているため、
too_large_excludes_screen は公理ではなく定理として証明できる。
-/

-- OverComplexはClosedODDCorridorの4条件を満たさないことを含意
-- （主物流ゲートが多管轄・広域にわたる都市は
--   境界定義・主体列挙が即座にはできない）
axiom over_complex_not_closed :
    ∀ c : SurveyCity, OverComplexForInitialODD c → ¬ ClosedODDCorridor c

-- DesignWorkはClosedODDCorridorの4条件が未充足であることを含意
-- （追加設計が必要 = 現時点では4条件のいずれかが欠けている）
axiom design_work_not_closed :
    ∀ c : SurveyCity, CorridorRequiresDesignWork c → ¬ ClosedODDCorridor c

-- TooLargeはPassesScreenを不成立にする（定理として証明）
-- PassesScreenの定義に ¬ TooLargeForODDClosure c が含まれているため
theorem too_large_excludes_screen :
    ∀ c : SurveyCity, TooLargeForODDClosure c → ¬ PassesScreen c :=
  fun _ h hps => hps.2.2.2.2.2.2.2.1 h

-- 東京：人口約1413万人（市域）・約3780万人（都市圏）
-- Source: Invest Tokyo
axiom tokyo_too_large : TooLargeForODDClosure SurveyCity.Tokyo

-- 大阪：阪神圏として多核。複数府県・複数港湾管理者。
-- Source: 国土交通省近畿地方整備局
axiom osaka_too_large : TooLargeForODDClosure SurveyCity.Osaka

-- 横浜・川崎：東京湾岸多主体圏。複数港湾管理者。
-- Source: 横浜港統計資料
axiom yokohama_kawasaki_too_large : TooLargeForODDClosure SurveyCity.YokohamaKawasaki

-- 名古屋：主物流ゲートが飛島ふ頭（飛島村）にある。
-- 飛島村・名古屋市・製造拠点の多管轄で主回廊が広域化。
-- Source: 名古屋港管理組合・飛島北南コンテナターミナル資料
axiom nagoya_over_complex :
    OverComplexForInitialODD SurveyCity.Nagoya

-- 福岡・北九州：二政令市・二主要港湾（博多港・北九州港）の構造。
-- Source: 福岡市港湾局・北九州港湾局
axiom fukuoka_kitakyushu_over_complex :
    OverComplexForInitialODD SurveyCity.FukuokaKitakyushu

-- 神戸：ポートアイランド─三宮への縮約は可能だが
-- 物流オペレーターとのハンドオフ設計が未完了（主体列挙未確定）。
-- Source: 神戸国際コンテナターミナル・Urban Innovation KOBE
axiom kobe_requires_design_work :
    CorridorRequiresDesignWork SurveyCity.Kobe

-- 仙台：港背後地の製造アンカー企業の一次資料特定が未完了。
-- Source: 仙台塩釜港湾管理局・Cross Sendai Lab
axiom sendai_requires_design_work :
    CorridorRequiresDesignWork SurveyCity.Sendai

-- 新潟：東港─工業─都心の線形連続性と東/西港区の境界設計が必要。
-- Source: 新潟東港コンテナターミナル・新潟市実証支援資料
axiom niigata_requires_design_work :
    CorridorRequiresDesignWork SurveyCity.Niigata

/-! ## 調査手順監査公理 -/

-- 調査プロトコルは都市別評価に入る前に固定した。
axiom survey_protocol_fixed :
    SurveyProtocolFixedBeforeEvaluation

-- SurveyDomainの全10都市圏に同じ調査テンプレートを適用した。
axiom common_template_all :
    ∀ c : SurveyCity, HasCommonSurveyTemplateApplied c

-- 各都市について調査日を記録した。
axiom survey_date_all :
    ∀ c : SurveyCity, HasSurveyDateRecorded c

-- 各都市について確認資料リストを記録した。
axiom source_list_all :
    ∀ c : SurveyCity, HasSourceListRecorded c

-- 各都市について、確認できなかった制度・ログ・統合要件を
-- 否定調査ログとして記録した。
axiom negative_search_log_all :
    ∀ c : SurveyCity, HasNegativeSearchLogRecorded c

-- 各都市について、肯定根拠・否定根拠・判定理由を含む
-- 都市別証拠カードを記録した。
axiom evidence_card_all :
    ∀ c : SurveyCity, HasCityEvidenceCardRecorded c

theorem same_depth_research_confirmed_all :
    ∀ c : SurveyCity, SameDepthResearchConfirmed c :=
  fun c =>
    ⟨survey_protocol_fixed,
     common_template_all c,
     survey_date_all c,
     source_list_all c,
     negative_search_log_all c,
     evidence_card_all c⟩

theorem hiroshima_research_confirmed :
    SameDepthResearchConfirmed SurveyCity.Hiroshima :=
  same_depth_research_confirmed_all SurveyCity.Hiroshima

theorem okayama_research_confirmed :
    SameDepthResearchConfirmed SurveyCity.Okayama :=
  same_depth_research_confirmed_all SurveyCity.Okayama

/-!
## ODD回廊 — 広島・岡山はClosedODDCorridorの定理

各都市について4サブ述語の原子公理を置き、
ClosedODDCorridorを定理として証明する。
これにより「閉じている」の根拠が完全に可視化される。

主評価回廊：
  広島：広島港国際CT(宇品) → 草津港・西部トラックターミナル
        → マツダ本社(府中町) → 広島駅/平和記念公園
  岡山：水島港国際CT → 水島工業地帯(倉敷市) → 倉敷美観地区
-/

-- 広島：HasBoundaryDefinition
-- HiDECSのIN/OUTゲート・コントロールセンターで
-- 宇品─府中町─広島駅の回廊境界を記述できる（約15km）
-- Source: https://www.h-port.co.jp/en/container/
axiom hiroshima_has_boundary :
    HasBoundaryDefinition SurveyCity.Hiroshima

-- 広島：HasLoggingPoints
-- HiDECS・Hi-CASで本船・コンテナ・荷役・通関を24時間記録
-- Source: 広島港HiDECS・Hi-CAS資料
axiom hiroshima_has_logging_points :
    HasLoggingPoints SurveyCity.Hiroshima

-- 広島：HasInterventionPath
-- Hiroshima Sandboxの多主体実証制度が介入経路設計を支える
-- Source: https://hiroshima-sandbox.jp/en/
axiom hiroshima_has_intervention_path :
    HasInterventionPath SurveyCity.Hiroshima

-- 広島：HasResponsibleActorsEnumerated
-- 広島港・草津港・マツダ・広島市が単一都市圏内で列挙可能
-- Source: 各一次資料（単一市・隣接町）
axiom hiroshima_has_actors_enumerated :
    HasResponsibleActorsEnumerated SurveyCity.Hiroshima

-- 広島のClosedODDCorridorは4原子公理から定理として証明
theorem hiroshima_corridor_closed :
    ClosedODDCorridor SurveyCity.Hiroshima :=
  ⟨hiroshima_has_boundary,
   hiroshima_has_logging_points,
   hiroshima_has_intervention_path,
   hiroshima_has_actors_enumerated⟩

-- 岡山：HasBoundaryDefinition
-- 水島港国際CTのゲート・管理棟で境界を記述できる
-- Source: 岡山県港湾課・水島港国際コンテナターミナル公式資料
axiom okayama_has_boundary :
    HasBoundaryDefinition SurveyCity.Okayama

-- 岡山：HasLoggingPoints
-- 水島港国際CTにNACCS・港湾施設総合管理システム
-- Source: 岡山県港湾課公式
axiom okayama_has_logging_points :
    HasLoggingPoints SurveyCity.Okayama

-- 岡山：HasInterventionPath
-- 水島工業地帯─倉敷中心部は車約20分（単一市内）
-- Source: 倉敷市移住定住ポータル
axiom okayama_has_intervention_path :
    HasInterventionPath SurveyCity.Okayama

-- 岡山：HasResponsibleActorsEnumerated
-- 水島港・水島コンビナート各社・倉敷市が同一市内で列挙可能
-- Source: 倉敷市・岡山県産業労働部
axiom okayama_has_actors_enumerated :
    HasResponsibleActorsEnumerated SurveyCity.Okayama

-- 岡山のClosedODDCorridorも4原子公理から定理として証明
theorem okayama_corridor_closed :
    ClosedODDCorridor SurveyCity.Okayama :=
  ⟨okayama_has_boundary,
   okayama_has_logging_points,
   okayama_has_intervention_path,
   okayama_has_actors_enumerated⟩

/-!
## PassesScreen — 広島・岡山は定理、脱落都市は補題から
-/

-- 広島のPassesScreenを原子公理から定理として証明
axiom hiroshima_has_port_base :
    HasPortLogisticsBase SurveyCity.Hiroshima
axiom hiroshima_has_manufacturing :
    HasManufacturingAnchor SurveyCity.Hiroshima
axiom hiroshima_has_human_flow :
    HasUrbanHumanFlow SurveyCity.Hiroshima
axiom hiroshima_has_oversight_feasibility :
    HasHumanOversightDesignFeasibility SurveyCity.Hiroshima
axiom hiroshima_has_odd_feasibility :
    HasODDCarveOutFeasibility SurveyCity.Hiroshima
axiom hiroshima_has_complexity :
    HasSufficientComplexityForGeneralization SurveyCity.Hiroshima
axiom hiroshima_not_too_large :
    ¬ TooLargeForODDClosure SurveyCity.Hiroshima

theorem hiroshima_passes_screen : PassesScreen SurveyCity.Hiroshima :=
  ⟨hiroshima_has_port_base,
   hiroshima_has_manufacturing,
   hiroshima_has_human_flow,
   hiroshima_has_oversight_feasibility,
   hiroshima_has_odd_feasibility,
   hiroshima_has_complexity,
   hiroshima_corridor_closed,
   hiroshima_not_too_large,
   hiroshima_research_confirmed⟩

-- 岡山のPassesScreen
axiom okayama_has_port_base :
    HasPortLogisticsBase SurveyCity.Okayama
axiom okayama_has_manufacturing :
    HasManufacturingAnchor SurveyCity.Okayama
axiom okayama_has_human_flow :
    HasUrbanHumanFlow SurveyCity.Okayama
axiom okayama_has_oversight_feasibility :
    HasHumanOversightDesignFeasibility SurveyCity.Okayama
axiom okayama_has_odd_feasibility :
    HasODDCarveOutFeasibility SurveyCity.Okayama
axiom okayama_has_complexity :
    HasSufficientComplexityForGeneralization SurveyCity.Okayama
axiom okayama_not_too_large :
    ¬ TooLargeForODDClosure SurveyCity.Okayama

theorem okayama_passes_screen : PassesScreen SurveyCity.Okayama :=
  ⟨okayama_has_port_base,
   okayama_has_manufacturing,
   okayama_has_human_flow,
   okayama_has_oversight_feasibility,
   okayama_has_odd_feasibility,
   okayama_has_complexity,
   okayama_corridor_closed,
   okayama_not_too_large,
   okayama_research_confirmed⟩

/-! ## 除外補題 -/

-- ClosedODDCorridorを持たない都市はPassesScreenを通過しない
theorem not_closed_fails_screen (c : SurveyCity)
    (h : ¬ ClosedODDCorridor c) : ¬ PassesScreen c :=
  fun hps => h hps.2.2.2.2.2.2.1

-- TooLargeForODDClosureを持つ都市はPassesScreenを通過しない（定理）
theorem too_large_fails_screen (c : SurveyCity)
    (h : TooLargeForODDClosure c) : ¬ PassesScreen c :=
  too_large_excludes_screen c h

theorem nagoya_fails_screen : ¬ PassesScreen SurveyCity.Nagoya :=
  not_closed_fails_screen SurveyCity.Nagoya
    (over_complex_not_closed SurveyCity.Nagoya nagoya_over_complex)

theorem fukuoka_fails_screen : ¬ PassesScreen SurveyCity.FukuokaKitakyushu :=
  not_closed_fails_screen SurveyCity.FukuokaKitakyushu
    (over_complex_not_closed SurveyCity.FukuokaKitakyushu
      fukuoka_kitakyushu_over_complex)

theorem kobe_fails_screen : ¬ PassesScreen SurveyCity.Kobe :=
  not_closed_fails_screen SurveyCity.Kobe
    (design_work_not_closed SurveyCity.Kobe kobe_requires_design_work)

theorem sendai_fails_screen : ¬ PassesScreen SurveyCity.Sendai :=
  not_closed_fails_screen SurveyCity.Sendai
    (design_work_not_closed SurveyCity.Sendai sendai_requires_design_work)

theorem niigata_fails_screen : ¬ PassesScreen SurveyCity.Niigata :=
  not_closed_fails_screen SurveyCity.Niigata
    (design_work_not_closed SurveyCity.Niigata niigata_requires_design_work)

theorem tokyo_fails_screen : ¬ PassesScreen SurveyCity.Tokyo :=
  too_large_fails_screen SurveyCity.Tokyo tokyo_too_large

theorem osaka_fails_screen : ¬ PassesScreen SurveyCity.Osaka :=
  too_large_fails_screen SurveyCity.Osaka osaka_too_large

theorem yokohama_kawasaki_fails_screen :
    ¬ PassesScreen SurveyCity.YokohamaKawasaki :=
  too_large_fails_screen SurveyCity.YokohamaKawasaki yokohama_kawasaki_too_large

/-!
## 定理1: screening_narrows_to_two
SurveyDomainの10都市圏にPassesScreenを適用すると、
通過するのは広島・岡山の2都市圏に絞られる。
-/

theorem screening_narrows_to_two :
    ∀ c : SurveyCity, PassesScreen c →
    c = SurveyCity.Hiroshima ∨ c = SurveyCity.Okayama := by
  intro c hc
  cases c with
  | Hiroshima          => exact Or.inl rfl
  | Okayama            => exact Or.inr rfl
  | Nagoya             => exact False.elim (nagoya_fails_screen hc)
  | Kobe               => exact False.elim (kobe_fails_screen hc)
  | FukuokaKitakyushu  => exact False.elim (fukuoka_fails_screen hc)
  | Sendai             => exact False.elim (sendai_fails_screen hc)
  | Niigata            => exact False.elim (niigata_fails_screen hc)
  | Tokyo              => exact False.elim (tokyo_fails_screen hc)
  | Osaka              => exact False.elim (osaka_fails_screen hc)
  | YokohamaKawasaki   => exact False.elim (yokohama_kawasaki_fails_screen hc)

/-!
## 制度統合公理 — 広島は定理、他都市はAI特化統合が未確認
-/

-- Source: https://hiroshima-ai-sandbox.jp/ (AI実装日本一を明示)
axiom hiroshima_ai_specific :
    HasAISpecificFocus SurveyCity.Hiroshima
-- Source: https://hiroshima-ai-sandbox.jp/issue (258件課題掲載)
axiom hiroshima_ai_matching :
    HasAIDeveloperMatching SurveyCity.Hiroshima
axiom hiroshima_problem_inventory :
    HasPublicProblemInventory SurveyCity.Hiroshima
-- Source: 広島での開発・実証を明示要件化
axiom hiroshima_in_region :
    RequiresInRegionDemonstration SurveyCity.Hiroshima
-- Source: 広島県補助金交付要綱（最大1億円・補助率1/2以内）
-- （補助金はHasPublicImplementationSupportの一形態として確認）
axiom hiroshima_public_support :
    HasPublicImplementationSupport SurveyCity.Hiroshima
-- Source: https://hiroshima-sandbox.jp/en/ (2018年開始・継承)
axiom hiroshima_coordination :
    HasAdministrativeCoordinationLayer SurveyCity.Hiroshima

theorem hiroshima_full_institutional_sandbox :
    FullInstitutionalSandboxMatch SurveyCity.Hiroshima :=
  ⟨hiroshima_ai_specific,
   hiroshima_ai_matching,
   hiroshima_problem_inventory,
   hiroshima_in_region,
   hiroshima_public_support,
   hiroshima_coordination⟩

-- 以下の否定公理は、AI関連制度・実証支援制度の存在を
-- 否定するものではない。
-- FullInstitutionalSandboxMatchの第1要件である
-- 「AI物流アシュアランス実証に特化した制度焦点」が、
-- 確認した一次資料上では確認できない、という否定である。

-- 岡山：GovTech Challenge OKAYAMA等は確認できるが、
-- AI物流アシュアランス特化の制度焦点としては未確認。
axiom okayama_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.Okayama
-- 名古屋：STATION Ai等は確認できるが、
-- AI物流アシュアランス特化の制度焦点としては未確認。
axiom nagoya_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.Nagoya
-- 神戸：Urban Innovation KOBE等は確認できるが、
-- AI物流アシュアランス特化の制度焦点としては未確認。
axiom kobe_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.Kobe
-- 福岡北九州：福岡市単独の実証支援は確認できるが、
-- 福岡市・北九州市一体圏のAI物流アシュアランス特化制度焦点としては未確認。
axiom fukuoka_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.FukuokaKitakyushu
-- 仙台：X-TECH等は確認できるが、
-- AI物流アシュアランス特化の制度焦点としては未確認。
axiom sendai_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.Sendai
-- 新潟：スマートシティ系制度は確認できるが、
-- AI物流アシュアランス特化の制度焦点としては未確認。
axiom niigata_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.Niigata
-- 東京：GovTech東京等は確認できるが、
-- 首都圏物流回廊のAI物流アシュアランス特化制度焦点としては未確認。
axiom tokyo_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.Tokyo
-- 大阪：大阪スマートシティ系制度は確認できるが、
-- AI物流アシュアランス特化の制度焦点としては未確認。
axiom osaka_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.Osaka
-- 横浜川崎：YOXOやME-BYO等は確認できるが、
-- AI物流アシュアランス特化の制度焦点としては未確認。
axiom yokohama_lacks_ai_specific :
    ¬ HasAISpecificFocus SurveyCity.YokohamaKawasaki

/-!
## 定理2: hiroshima_unique_full_institutional_sandbox
SurveyDomain内でFullInstitutionalSandboxMatchを
満たすのは広島のみ。

FullInstitutionalSandboxMatch は6要件の連言であるため、
本定理では第1要件 HasAISpecificFocus の不成立により
各都市の FullInstitutionalSandboxMatch 不成立を導く。
残り5要件の有無は Evidence Report の6要件評価で監査する。
-/

theorem hiroshima_unique_full_institutional_sandbox :
    ∀ c : SurveyCity, FullInstitutionalSandboxMatch c →
    c = SurveyCity.Hiroshima := by
  intro c hc
  cases c with
  | Hiroshima          => rfl
  | Okayama            => exact absurd hc.1 okayama_lacks_ai_specific
  | Nagoya             => exact absurd hc.1 nagoya_lacks_ai_specific
  | Kobe               => exact absurd hc.1 kobe_lacks_ai_specific
  | FukuokaKitakyushu  => exact absurd hc.1 fukuoka_lacks_ai_specific
  | Sendai             => exact absurd hc.1 sendai_lacks_ai_specific
  | Niigata            => exact absurd hc.1 niigata_lacks_ai_specific
  | Tokyo              => exact absurd hc.1 tokyo_lacks_ai_specific
  | Osaka              => exact absurd hc.1 osaka_lacks_ai_specific
  | YokohamaKawasaki   => exact absurd hc.1 yokohama_lacks_ai_specific

/-!
## 定理3: hiroshima_uniquely_satisfies_all_conditions
定理1と定理2の真の交差。

証明の構造：
  1. 定理1を使い、PassesScreen c から c ∈ {広島, 岡山} を得る
  2. c = 岡山 の場合、FullInstitutionalSandboxMatch c と
     okayama_lacks_ai_specific が矛盾する
  3. よって c = 広島
-/

theorem hiroshima_uniquely_satisfies_all_conditions :
    ∀ c : SurveyCity,
    PassesScreen c →
    FullInstitutionalSandboxMatch c →
    c = SurveyCity.Hiroshima := by
  intro c hps hfm
  rcases screening_narrows_to_two c hps with rfl | rfl
  · rfl
  · exact absurd hfm.1 okayama_lacks_ai_specific


/-!
## 定理4: 世界標準実装には広島が唯一の候補

### 主張

「世界標準の自律型AI物流アシュアランス実装」には
FullInstitutionalSandboxMatchが構造的に必要であり、
SurveyDomain内でそれを満たすのは広島のみ（定理2）。

∴ 世界標準実装の候補は広島のみ。

### 定理2との関係

定理2：FullInstitutionalSandboxMatch → 広島のみ
定理4：WorldStandard → FullInstitutionalSandboxMatch → 広島のみ

定理4は定理2の上流に1公理を置いた拡張であり、
定理2の証明をそのまま再利用する。

### 「世界標準」の定義

単なるPoC（概念実証）ではなく、
以下を同時に満たす実装を「世界標準」と定義する：

1. 国際規格準拠：EU AI Act・NIST AI RMF・ISO 42001 の
   要求事項を満たした形で運用・監査できること
2. 規制説明可能性：規制当局への責任連鎖の説明が
   文書として提出できること
3. 国際発信可能性：G7 Hiroshima AI Process等の
   国際AIガバナンス規範の文脈で展開・発信できること

### なぜ公的サンドボックス機能が必要か

EU AI Act Art.25/26 はAIバリューチェーン全体での
責任文書化を要求する。都市スケールの自律型物流では
港湾・倉庫・製造・配送・行政が責任主体となるため、
これらを束ねる公的調整機能なしには
責任連鎖の文書化が構造的に困難。

NIST AI RMF GOVERN は組織横断のリスク管理体制を要求する。
単一企業では市を越えた多主体調整は原理的に困難であり、
公的主体の関与が実装の前提条件となる。

G7 Hiroshima AI Process は国際的なAIガバナンス規範として
政府認証の枠組みを前提とする。したがって
国際展開・標準化発信には政府認証機能との接続が必要。

これらを総合すると、「世界標準実装」には
FullInstitutionalSandboxMatchが構造的に必要である。
-/

/-!
### AutonomousAILogisticsWorldStandardの6要素定義

世界標準実装を6つの規格由来要件として定義する。
各要件はFullInstitutionalSandboxMatchの各構成要素に
対応しており、6本の橋渡し公理から
world_standard_requires_institutional_sandbox を
公理ではなく定理として証明できる。
-/

-- EU AI Act Art.25：AIバリューチェーン義務
-- プロバイダーはデプロイヤーとの責任文書化を協調する義務
-- Source: https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX%3A32024R1689 Art.25
opaque MeetsHighRiskAIActValueChainDuties : SurveyCity → Prop

-- EU AI Act Art.26：デプロイヤーの運用管理義務
-- デプロイヤーは地域内での運用管理・監視を実施する義務
-- Source: EU AI Act Art.26
opaque SupportsDeployerOperationalControl : SurveyCity → Prop

-- NIST AI RMF GOVERN 1.1：多主体AIの役割・責任・権限
-- 複数主体が関与するAIシステムの責任連鎖を明確化する
-- Source: https://airc.nist.gov/AI_RMF_Knowledge_Base/AI_RMF
opaque HasMultiActorResponsibilityChain : SurveyCity → Prop

-- EU AI Act Art.12：高リスクAIのログ要件
-- AI判断の入力・出力・根拠を監査可能な形で記録する
-- Source: EU AI Act Art.12
opaque HasPublicAuditabilityForProblems : SurveyCity → Prop

-- EU AI Act Art.57：規制サンドボックスにおける実装支援
-- AIシステムの開発・試験・実証を支援するメカニズム
-- Source: EU AI Act Art.57
opaque HasImplementationSupportMechanism : SurveyCity → Prop

-- G7 Hiroshima AI Process：国際AIガバナンス規範への接続
-- 国際的なAIガバナンス枠組みとの制度的意味接続
-- Source: https://www.japan.go.jp/kizuna/2024/02/hiroshima_ai_process.html
opaque HasInternationalGovernanceAnchor : SurveyCity → Prop

-- 世界標準の自律型AI物流アシュアランス実装
-- 6要件の合成として定義（opaque → def）
-- これにより world_standard_requires_institutional_sandbox が定理になる
def AutonomousAILogisticsWorldStandard (c : SurveyCity) : Prop :=
  MeetsHighRiskAIActValueChainDuties c ∧
  SupportsDeployerOperationalControl c ∧
  HasMultiActorResponsibilityChain c ∧
  HasPublicAuditabilityForProblems c ∧
  HasImplementationSupportMechanism c ∧
  HasInternationalGovernanceAnchor c

/-! ### 6本の橋渡し公理

FullInstitutionalSandboxMatchの各要件が
AutonomousAILogisticsWorldStandardの対応要件から
導かれることを公理として記録する。
各公理は独立した規格条文に対応しており、
単独で検証・反論可能。
-/

-- 橋渡し①：EU AI Act Art.25 → HasAdministrativeCoordinationLayer
-- AIバリューチェーン義務の履行には、
-- 都市スケールでの行政横断調整層が必要
-- （単独企業はバリューチェーン全体への指示権限を持てない）
axiom value_chain_duties_require_coordination :
    ∀ c : SurveyCity,
    MeetsHighRiskAIActValueChainDuties c →
    HasAdministrativeCoordinationLayer c

-- 橋渡し②：EU AI Act Art.26 → RequiresInRegionDemonstration
-- デプロイヤー運用管理義務の実施には、
-- 地域内実証が制度として前提化されていることが必要
axiom operational_control_requires_in_region_demo :
    ∀ c : SurveyCity,
    SupportsDeployerOperationalControl c →
    RequiresInRegionDemonstration c

-- 橋渡し③：NIST AI RMF GOVERN → HasAIDeveloperMatching
-- 多主体責任連鎖の構築には、
-- AI開発者と現場課題保有者のマッチング機能が必要
axiom multi_actor_chain_requires_matching :
    ∀ c : SurveyCity,
    HasMultiActorResponsibilityChain c →
    HasAIDeveloperMatching c

-- 橋渡し④：EU AI Act Art.12 → HasPublicProblemInventory
-- ログ・監査可能性の確保には、
-- 解くべき問題の公開整理（問題インベントリ）が必要
-- ※本ファイルでの世界標準実装モデルとして要求する。
--   非公開監査証跡等の代替制度設計の可能性は排除しない。
axiom public_auditability_requires_problem_inventory :
    ∀ c : SurveyCity,
    HasPublicAuditabilityForProblems c →
    HasPublicProblemInventory c

-- 橋渡し⑤：EU AI Act Art.57 → HasPublicImplementationSupport
-- 規制サンドボックスでの実装支援には、
-- 公的な実装支援（補助金・実証支援等）が必要
-- ※本ファイルでは補助金を含む公的支援として要求する。
axiom implementation_requires_public_support :
    ∀ c : SurveyCity,
    HasImplementationSupportMechanism c →
    HasPublicImplementationSupport c

-- 橋渡し⑥：G7 Hiroshima AI Process → HasAISpecificFocus
-- 国際AIガバナンス規範との接続には、
-- AI物流アシュアランス実証に特化した制度焦点が必要
-- （汎用スマートシティ制度では国際規範接続の根拠が弱い）
-- ※本ファイルでの世界標準実装モデルとして要求する。
axiom governance_anchor_requires_ai_focus :
    ∀ c : SurveyCity,
    HasInternationalGovernanceAnchor c →
    HasAISpecificFocus c

-- world_standard_requires_institutional_sandboxは
-- 6本の橋渡し公理から定理として証明される（公理ではない）
theorem world_standard_requires_institutional_sandbox :
    ∀ c : SurveyCity,
    AutonomousAILogisticsWorldStandard c →
    FullInstitutionalSandboxMatch c :=
  fun c h =>
    ⟨governance_anchor_requires_ai_focus c h.2.2.2.2.2,
     multi_actor_chain_requires_matching c h.2.2.1,
     public_auditability_requires_problem_inventory c h.2.2.2.1,
     operational_control_requires_in_region_demo c h.2.1,
     implementation_requires_public_support c h.2.2.2.2.1,
     value_chain_duties_require_coordination c h.1⟩

/-!
### 定理4: hiroshima_only_world_standard_candidate

「SurveyDomain内で世界標準の自律型AI物流アシュアランス実装が
 可能な都市は広島のみ」

証明：
  WorldStandard c
  → FullInstitutionalSandboxMatch c  （world_standard_requires...）
  → c = Hiroshima                    （定理2）
-/

theorem hiroshima_only_world_standard_candidate :
    ∀ c : SurveyCity,
    AutonomousAILogisticsWorldStandard c →
    c = SurveyCity.Hiroshima :=
  fun c h =>
    hiroshima_unique_full_institutional_sandbox c
      (world_standard_requires_institutional_sandbox c h)

-- 対偶：公的サンドボックス機能がなければ世界標準実装は不可能
theorem no_sandbox_no_world_standard :
    ∀ c : SurveyCity,
    ¬ FullInstitutionalSandboxMatch c →
    ¬ AutonomousAILogisticsWorldStandard c :=
  fun c h_no_sandbox h_world =>
    h_no_sandbox (world_standard_requires_institutional_sandbox c h_world)

/-!
## 候補内分化記録 / Differentiation records

定理1・2・3とは独立した、2都市（広島・岡山）の比較記録。
-/

-- HasLoggingPoints:
-- 港湾・通関・施設利用等について、業務上又は行政上の
-- イベント記録点が存在すること。公開性までは要求しない。
--
-- HasExternallyInspectablePortEventLogging:
-- 港湾イベント又は貨物状態の一部について、外部から照会可能又は
-- 公開資料上で確認可能なログ基盤が存在すること。
opaque HasExternallyInspectablePortEventLogging : SurveyCity → Prop
opaque HasInternationalAIGovernanceSemanticLink : SurveyCity → Prop

-- 広島：HiDECS（外部照会可能な港湾・貨物情報基盤）
-- Source: https://www.h-port.co.jp/en/container/
axiom hiroshima_has_port_logging :
    HasExternallyInspectablePortEventLogging SurveyCity.Hiroshima

-- 広島：G7 Hiroshima AI Process（国際AIガバナンス意味接続）
-- Source: https://www.japan.go.jp/kizuna/2024/02/hiroshima_ai_process.html
axiom hiroshima_has_governance_link :
    HasInternationalAIGovernanceSemanticLink SurveyCity.Hiroshima

-- 岡山：NACCSや港湾施設総合管理システムは確認できるが、
-- 広島HiDECS型の外部照会可能な港湾・貨物情報基盤は未確認。
axiom okayama_lacks_public_port_logging :
    ¬ HasExternallyInspectablePortEventLogging SurveyCity.Okayama

-- 岡山：G7 Hiroshima AI Process相当の接続なし
axiom okayama_lacks_governance_link :
    ¬ HasInternationalAIGovernanceSemanticLink SurveyCity.Okayama

end AutonomousAILogisticsAssuranceTestbed

/-!
## Supplementary National Check

### Scope

This section records a supplementary national-level check.

The main theorems above are complete over the predefined
SurveyDomain of ten metropolitan candidates.

This section is not used as a premise for the main SurveyDomain
theorems. It records a compact national comparison indicating that
the same conclusion is consistent with a broader national screen.

### Formal Status

The predicates PassesScreenN and FullMatchN are independent
national-scope predicates. The theorem below is conditional on the
two stated national evidence axioms and is therefore supplementary
to the main SurveyDomain proof.

### Evidence Basis

- 全国制度スクリーニング結果（47都道府県+政令市調査）
  広島県「ひろしまAIサンドボックス」ウェブサイト
  福岡市「実証実験フルサポート事業」資料
- ASAM ODD調査（福岡単独ODD回廊分析）
-/

namespace NationalExtension

/-! ### 全国都市型

SurveyDomainを超えた全国スコープのために、
最小限の構造を持つ都市型を定義する。

FukuokaCity は FukuokaKitakyushu（SurveyCity）とは別物。
SurveyCity.FukuokaKitakyushu は二都市圏一体でOverComplex。
NationalCity.FukuokaCity は福岡市単独であり、
制度軸ではFullMatchだがODD軸（製造アンカー）で落ちる。

Other は調査済み全国自治体（広島・福岡市以外の
45道府県・主要政令市）。PartialMatch以下と確認済み。
-/

inductive NationalCity where
  | Hiroshima    -- 広島（SurveyDomainと同一）
  | FukuokaCity  -- 福岡市単独（唯一の制度軸競合候補）
  | Other        -- 全国その他（45道府県・主要政令市、調査済み）
  deriving DecidableEq, Repr

-- 全国スコープのスクリーニング述語
opaque PassesScreenN : NationalCity → Prop
-- 全国スコープの制度統合述語
opaque FullMatchN : NationalCity → Prop

/-! ### 全国調査公理 -/

-- 全国調査公理1：FullMatchは広島と福岡市のみ
-- 47都道府県+主要政令市を同一テンプレートで調査した結果。
-- FullMatch該当：
--   広島県：ひろしまAIサンドボックス
--     （AI特化・開発者マッチング・課題公開・県内実証・補助金・調整層）
--   福岡市：実証実験フルサポート事業
--     （全国公募・市内実証フルサポート等）
-- 他45道府県・政令市：PartialMatch以下
-- Source: 全国制度スクリーニング結果（47都道府県+政令市調査）
axiom national_full_match_unique :
    ∀ c : NationalCity, FullMatchN c →
    c = NationalCity.Hiroshima ∨ c = NationalCity.FukuokaCity

-- 全国調査公理2：福岡市単独はPassesScreenを満たさない
-- ODD調査における判定：
--   「福岡単独の主評価回廊は製造アンカーが弱い」
--   博多港─福岡市内─博多駅の回廊に、Mazda相当の
--   製造サプライチェーンアンカーが存在しない。
--   → HasManufacturingAnchor不成立
--   → PassesScreen不成立
-- Source: ASAM ODD都市比較調査（福岡単独ODD回廊分析）
axiom fukuoka_city_fails_passesscreen :
    ¬ PassesScreenN NationalCity.FukuokaCity

/-! ### 全国版定理3

「全国47都道府県・全政令市の中で、
 PassesScreen かつ FullInstitutionalSandboxMatch を
 同時に満たすのは広島のみ」

証明の構造：
  1. national_full_match_unique から
     FullMatchN c → c ∈ {広島, 福岡市} を得る
  2. 広島のケース：直接成立
  3. 福岡市のケース：fukuoka_city_fails_passesscreen と
     PassesScreenN c が矛盾 → 除外
  4. Otherのケース：national_full_match_unique が
     Other ∈ {広島, 福岡市} を要求するが
     DecidableEq により両方とも矛盾 → 除外
-/

-- 存在公理：広島は全国版の両条件を実際に満たす
-- （本体のhiroshima_passes_screenとhiroshima_full_institutional_sandbox
--   に対応する全国版。PassesScreenNとPassesScreenが
--   形式的に接続されていないため独立した公理として置く）
axiom hiroshima_passes_screen_n :
    PassesScreenN NationalCity.Hiroshima

axiom hiroshima_full_match_n :
    FullMatchN NationalCity.Hiroshima

/-! ### 全国版定理3（一意性）

「全国47都道府県・全政令市の中で、
 PassesScreen かつ FullInstitutionalSandboxMatch を
 同時に満たすのは広島のみ」

証明の構造：
  1. national_full_match_unique から
     FullMatchN c → c ∈ {広島, 福岡市} を得る
  2. 広島のケース：直接成立
  3. 福岡市のケース：fukuoka_city_fails_passesscreen と矛盾
  4. Otherのケース：DecidableEq で矛盾
-/

theorem national_hiroshima_unique :
    ∀ c : NationalCity,
    PassesScreenN c →
    FullMatchN c →
    c = NationalCity.Hiroshima := by
  intro c hps hfm
  cases c with
  | Hiroshima   => rfl
  | FukuokaCity => exact absurd hps fukuoka_city_fails_passesscreen
  | Other       =>
    exfalso
    rcases national_full_match_unique NationalCity.Other hfm with h | h
    · exact absurd h (by decide)
    · exact absurd h (by decide)

/-! ### 全国版定理3（存在＋一意性）

一意性だけでなく、広島が実際に条件を満たすことも示す。
「広島のみが存在し、かつ唯一である」という完全な主張。
-/

theorem national_hiroshima_exists_and_unique :
    (∃ c : NationalCity,
      PassesScreenN c ∧ FullMatchN c) ∧
    (∀ c : NationalCity,
      PassesScreenN c → FullMatchN c →
      c = NationalCity.Hiroshima) :=
  ⟨⟨NationalCity.Hiroshima,
    hiroshima_passes_screen_n,
    hiroshima_full_match_n⟩,
   national_hiroshima_unique⟩

end NationalExtension
