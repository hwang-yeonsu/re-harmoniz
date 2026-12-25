# 전체 예시 — 질문 하나가 첫 자료부터 매듭까지 가는 과정

[English](WALKTHROUGH.md) · **한국어**

실무 질문 하나가 스킬 여덟 개를 모두 거칩니다. 단계마다 무엇이 쓰이고 당신에게 무엇을 묻는지 볼 수 있습니다. 도구와 논문은 실제로 있는 것이고, 조사 결과와 수치는 흐름을 보여 주려고 지어낸 것입니다.

처음이라면 [빠른 시작](../README.ko.md#빠른-시작)부터 보세요. 명령 하나만 찾아보려면 [`SKILLS.ko.md`](SKILLS.ko.md)를 보세요.

## 루프 한눈에 보기

```
  질문 선언                  D1: ≤65B 학습 런에서 32-bit Adam을 8-bit로 바꿀까?   (open)
      │
      ▼
  voicing                ── 프레임 · reframe · 지형 스캔 · 선택지 · crux
      │                     → 첫날 답: 잠정 결론, 정직한 신뢰도, 1세대
      ▼
  crux 고르기            ── 정보가치가 가장 큰 것: 영향 × 불확실성 × 도달 가능성 — 당신이 고름
      │                     파일럿이 필요하면 → experiment-design · 당신의 판정이 필요하면 → critique
      ▼
  파고 고치기            ── 격리된 리서처: direct · practice · adjacent · counter
      │                     → crux 판독이 움직이고, 결론·조건·신뢰도를 고침
      ▼
  레드팀                 ── 격리된 렌즈: premortem · alternative · transfer
      │                     fatal / condition / note → 흡수 — 질문을 줄여서 피하지 않음;
      │                     fatal은 모두 격리된 재판정 한 번을 거침 — 직접 지우지 않음
      ├─ 통과 ─▶ 답의 세대 +1, Unresolved: 줄은 모두 제거
      └─ 재판정에서도 fatal이 남음 ─▶ 결론 하향 + Unresolved: 줄, 세대는 유지
      │
      ▼   ↺ 다음 세션, 다음 crux — 답이 answerable해질 때까지
  answerable             ── 당신이 매듭지음(critique); 그 답의 crux 원장은 가지치기 후보가 됨
```

새 자료나 새 의심이 쌓일 때마다 세션을 돌리세요. 자동으로 결정되는 건 없습니다. crux도 당신이 고르고, 당신만 내릴 수 있는 판정 — 매듭짓기, 가치 판단, reframe — 도 당신이 하고, 무엇을 자를지도 당신이 정합니다. 답이 레드팀을 한 번 이상 견뎠고(세대 ≥ 2), 결론을 뒤집을 열린 crux가 없고, `**Unresolved:**` 줄이 남아 있지 않고, 결론을 바꿀 계획·진행 중인 실험이 없으면 그 답은 **answerable**입니다. (`**Unresolved:**` 줄은 아직 어떤 레드팀도 해소하지 않은 것 — 남은 fatal, 또는 세션 밖에서 바뀐 결론 — 을 표시합니다.)

## 예시

스코프는 `Research_optimizers`(학습 단계 최적화)이고, 추론용 평행 스코프 `Research_serving`이 이미 존재합니다.

## ⓪ 질문 선언

리서치를 시작하기 전에, 스코프 `CLAUDE.md`가 이 스코프의 용도를 말해 둡니다(`reharm:root`가 스코프를 세팅할 때 이걸 묻습니다):

```markdown
### Goal & Open Decisions

**Goal:** 모델 품질을 잃지 않으면서 학습 파이프라인의 메모리 예산을 줄인다

| ID | Decision to settle | Status |
|---|---|---|
| D1 | ≤65B 학습 런에서 32-bit Adam을 8-bit로 바꿀까? | open |
```

꼴을 보세요: 맥락(*≤65B 학습 런*), 접근(*8-bit Adam*), 그리고 하거나 안 하거나 하는 일. "*8-bit Adam이 32-bit만큼 좋은가?*"가 아닙니다 — 그건 세상에 관한 질문이죠. 이후 모든 단계가 D1에 맞춰 재어집니다. (아직 질문이 없다면? `/reharm:voicing <주제>`가 후보를 제안하고, 당신이 고릅니다.)

## ① 가진 자료 안착 — `reharm:root`

```bash
/reharm:root Research_optimizers https://github.com/bitsandbytes-foundation/bitsandbytes
/reharm:root Research_optimizers https://arxiv.org/abs/2110.02861
```

두 번째는 논문 *8-bit Optimizers via Block-wise Quantization*(Dettmers et al.)입니다.

출처마다 `.raw/`에 안착하고 `sources/` 페이지를 **하나**씩 얻습니다. 페이지는 격리된 sub-agent가 쓰므로 한 출처의 서술 틀이 다른 출처로 새어들지 않습니다. 논문은 단언을 스무 개쯤 하는데, 그것들은 페이지에 평문 `## key_claims`로 남고 — 기록으로 남아 인용할 수 있고 비용은 0입니다 — `## Implications`가 그것들이 D1에 무엇을 뜻하는지 몇 줄로 말합니다: *테스트한 규모에서는 8-bit를 지지 · crux 후보 제기: 학습이 안정적이려면 안정적 임베딩 레이어가 필요했다 · 우리 같은 데이터에 대해서는 말이 없음*. **주장은 발행하지 않습니다.**

## ② 틀을 잡고, 첫날 답하기 — `reharm:voicing`

```bash
/reharm:voicing D1
```

voicing이 D1의 틀을 잡습니다 — 맥락 A(≤65B 런, 지금의 메모리 예산, 기존 파이프라인), 접근 B(8-bit 옵티마이저 상태), 여기서 *합리적*이 뜻하는 것(줄어드는 메모리 대 품질 위험, 수고, 되돌릴 수 있는지), 걸린 판돈(되돌릴 수 있는 설정 변경: 양방향 문) — 그리고 당신만 아는 것을 한 번 묻습니다. reframe도 제안합니다 — *넓게:* "우리 런에서 옵티마이저 메모리를 줄이는 방법은?"(샤딩하거나 인수분해한 옵티마이저 상태까지 선택지에 들어옴), *뒤집어:* "메모리 예산이 정말 고정인가?" — 그리고 당신이 *뒤집어* reframe을 검토하고 싶다고 하니 그것을 판정용으로 `questions/`에 적재합니다. 격리된 리서처 넷이 실무 현황, 대안, 참조 집단, 인접 분야를 스캔합니다. 그다음 `deliverables/8bit-adam-answer.md`를 **1세대**로 씁니다:

```markdown
**Bottom line:** Adopt-if — 우리 규모에서 품질이 유지되면 ≤65B 런을 8-bit Adam으로 전환. 다음: C1 파기.
**Expected gain:** 옵티마이저 메모리가 파라미터 10억 개당 8 GB에서 2 GB로 줄어듦 (숫자 형식에서 계산한 값, 우리 런에서는 아직 측정 안 함)
**Confidence:** low — C1이 상한 · g1

## Cruxes
| ID | Crux | Moves the verdict how | Reading · confidence | Evidence | Status | Next probe |
|---|---|---|---|---|---|---|
| C1 | 우리 같은 런에서 8-bit가 32-bit 품질과 같은가? | 예 → 전환; 아니오 → 32-bit 유지 | 그럴듯함 · low | [[8bit-optimizers-paper]] | open | dig |
| C2 | 우리 모델에 안정적 임베딩 레이어가 필요한가? | 예 → 그 레이어를 켜고 전환; 아니오 → 없이 전환 | 그럴듯함 · medium | [[8bit-optimizers-paper]] | open | dig |
| C3 | 줄어드는 메모리의 대가로 eval-loss 격차를 얼마까지 감수할까? | 어느 정도는 → 격차가 그 안이면 전환; 전혀 안 됨 → 32-bit 유지 | 아직 판정 없음 · low | — | open | ruling: 당신의 기준선 |
```

페이지의 나머지 — `## Frame`, `## Options`(현상 유지, 레이어가 있는/없는 8-bit, 샤딩한 상태), `## Adjacent evidence`, `## Answer`, `## Conditions & risks`, `## Next probes` — 도 같은 계약을 따릅니다. 첫날 신뢰도가 낮은 건 괜찮습니다. 무엇을 기다리는지 정확히 말하는 잠정 답이 이후 모든 세션에 표적을 줍니다.

## ③ 첫 세션 — `reharm:reharmonization` (`E0001.md` 작성)

Phase B가 열린 crux를 정보가치 — *영향 × 불확실성 × 도달 가능성* — 로 순위를 매기고, C3는 당신의 위험 선호만이 정할 수 있으니 당신에게 돌립니다. 당신은 C1을 고릅니다. Phase C가 격리된 리서처 넷으로 C1을 팝니다: **direct**(독립적인 두 번째 평가), **practice**(갈아탄 팀들의 전환기와 이슈 스레드), **adjacent**(학습에서 정밀도를 낮췄던 이전 사례들은 어떻게 됐나 — fp16은 loss scaling이 있어야 안전했다), **counter**(품질 저하 보고). 이제 두 출처가 엇갈리므로 세션이 C1의 근거 원장 `claims/8bit-adam-matches-32bit-quality.md`(`serves: ["D1"]`)를 발행합니다. C1의 판독은 *≤65B에서는 독립 보고 두 건에서 유지; 우리 데이터로는 미검증* · medium으로 움직이고, 답은 그에 맞춰 고쳐집니다.

Phase D가 고친 답을 공격합니다. 원장은 주장 반박자에게 가고, 반박자들은 그것을 *쓰임새대로* 판정합니다 — `use:` 줄이 C1의 판독을 인용합니다. 근거 렌즈는 주장의 문구가 근거보다 넓다는 걸 찾아내지만(동등성 보고는 65B에서 멈춤), C1은 ≤65B 부분에만 기대므로 그건 반박이 아니라 note로 돌아옵니다.

답은 격리된 레드팀 렌즈 셋에 갑니다. `premortem`: *모든 런을 한꺼번에 바꿨고, 메모리 예산을 절감분에 맞춰 다시 짠 뒤 몇 주 만에 한 런이 발산했는데, 빠진 안정적 임베딩 레이어 탓인지 아무도 가려낼 수 없었다.* `transfer`: *동등성 근거는 공개 벤치마크 모델에서 나왔고, 당신의 데이터 구성은 다르다.* 둘 다 `condition`이고, 질문을 줄이는 대신 결론에 흡수됩니다 — 결론은 *안정적 임베딩 레이어를 켜고 우리 ≤65B 런 하나에서 8-bit Adam을 파일럿; eval-loss 격차가 허용치 안이면 채택, 아니거나 학습이 발산하면 중단*이 됩니다. `alternative`는 옵티마이저 상태 샤딩을 최대한 변호하고, 답은 이제 그쪽이 언제 이기는지도 적습니다. 이 조건들을 흡수하면서 결론 자체가 바뀌었고 — *adopt-if*가 *pilot*이 됨 — 그 결론은 아직 어떤 렌즈도 보지 못했으므로, 렌즈 셋을 고친 페이지에 한 번 다시 띄웁니다. 재판정에서 fatal이 나오지 않으니 답은 살아남습니다: **2세대**. C1은 일단 `open`으로 남습니다: 파일럿의 kill 기준이 우리 런에서 C1을 직접 관찰하겠지만, 파일럿이 답을 crux에 대해 robust하게 만드는 것은 `reharm:experiment-design`이 그것을 사전 등록해 그 기준을 못 박은 뒤부터입니다(⑦). C2도 `open`으로 남습니다: 레이어는 예방 차원에서 켜 두지만 그게 필요한지는 파일럿에서 아무것도 관찰하지 않고, 아무도 확인하지 않는 조건은 crux를 해소하지 못합니다. 헤더는 이제 아무도 정하지 않은 허용치, C3를 상한으로 명시합니다.

## ④ 인접 분야에서 빌려오기 — `reharm:modal-interchange`

```bash
/reharm:modal-interchange D1
```

E0001의 파기가 이미 adjacent 각도를 돌렸습니다. 이건 그 위에 더하는 전용 패스입니다(pushing은 다른 할 일이 없을 때 권하지만, 언제든 돌릴 수 있습니다). 인접 모드가 D1을 도메인 용어 없이 다시 씁니다 — *몇몇 민감한 레이어에서 먼저 깨지는 저정밀 상태* — 그리고 같은 문제를 겪는 분야로 추론 단계 양자화와 혼합 정밀도 학습을 제안합니다. 분야마다 격리된 리서처 하나가 붙고, 답에는 이런 `## Adjacent evidence` 행이 붙습니다: *what transfers:* 민감한 레이어는 구조적으로 붙들어야 한다(채널별 캘리브레이션, 더 높은 정밀도로 남겨 둔 레이어) · *transfers if:* 우리 모델의 민감한 레이어가 임베딩이다 · *bearing:* 안정적 임베딩 레이어를 유지하는 쪽을 지지(C2). 그 분야들이 보고한 크기는 옮겨 오지 않습니다. 결론에 수치가 필요하다면 그건 여기서 잴 crux가 됩니다. 결론, 판독, 신뢰도는 건드리지 않습니다 — 추가분은 다음 세션의 `transfer` 렌즈가 판정합니다. (형제 스코프가 있으니 `/reharm:modal-interchange Research_optimizers Research_serving`으로 스코프 간 모드를 돌릴 수도 있습니다: 원본 상태의 `borrowed:` 스냅샷을 지닌 인용 전용 매시업을 발행하고, 그것도 답에 `## Adjacent evidence` 행으로 들어갑니다.)

## ⑤ 당신만 할 수 있는 판정 — `reharm:critique`

critique가 C3를 당신 앞에 놓고, 당신은 *32-bit 기준선 대비 1% 이내의 격차라면 줄어드는 메모리만큼의 값어치가 있다*고 판정합니다 — 그 판정이 crux 행의 판독으로 적히고(`owner ruling, <날짜>`) `resolved`가 됩니다. 그다음 critique가 상한 규칙으로 신뢰도를 다시 계산합니다: 이제 가장 약한 열린 crux는 판독이 둘 다 medium인 C1과 C2이므로 신뢰도는 `low`에서 `medium`으로 오릅니다. 결론 자체 — 파일럿 — 는 바뀌지 않으므로 `**Unresolved:**` 줄은 필요 없습니다. ②에서 나온 *뒤집어* reframe은 기각합니다. 제안은 당신이 적은 이유와 함께 archived 처리됩니다. 유의할 점: critique는 세대를 절대 올리지 않습니다. 답의 세대는 세션에서 레드팀을 견뎌야만 얻습니다.

## ⑥ 답 갱신 — `reharm:ensemble`

당신의 판정으로 답이 stale해졌으니, ensemble이 위키가 이미 가진 것을 페이지의 나머지에 접어 넣습니다: 요지에 1% 기준선이 들어가고, `## Answer`, `## Conditions & risks`, `## Next probes`가 판정과 인접 행에 맞춰 다시 쓰입니다. crux의 상태도 신뢰도도 바꾸지 않습니다 — 그건 당신의 판정이 움직였습니다 — 그리고 세대도 얻지 않습니다. (근거가 다른 결론을 가리켰다면 결론을 고쳐 쓸 수는 있었지만, 다음 세션의 레드팀이 해소할 `**Unresolved:**` 줄과 함께였을 겁니다.)

## ⑦ 파일럿 사전 등록 — `reharm:experiment-design`

```bash
/reharm:experiment-design D1/C1
```

파일럿의 기준은 돌리기 전에 못 박습니다. 걸린 결정은 두 결론 갈래입니다 — CONFIRM → ≤65B 런을 8-bit Adam으로 전환 / REFUTE → 32-bit를 유지하고 메모리 예산 재편성. 레이어를 켠 채 eval-loss 격차가 1% 이내면 **채택**, 학습이 발산하거나 격차가 그보다 크면 **중단**, 그리고 기록할 조건(모델 크기, 데이터, 하드웨어). 그런 다음 쉬운 말로 정리한 목표를 러너 — 직접 설정한 외부 러너, 또는 플러그인의 기본 runner-worker — 에 넘기고 멈춥니다. 설계·기록만 할 뿐 코드는 절대 실행하지 않습니다. crux의 상태도 바꾸지 않지만, kill 기준이 못 박혔으니 이제 세션이 C1을 `robust`로 표시할 수 있습니다.

## ⑧ 파일럿이 도는 동안 파고, 결과를 import — `reharm:reharmonization` (`E0002.md`, `E0003.md` 작성)

파일럿을 시작합니다. 그것이 도는 동안 다음 세션은 파기로 아직 움직일 수 있는 유일한 crux인 C2를 겨눕니다. Phase C가 그것을 파고 — 실무 보고와 인접 행들이 우리 같은 런에는 레이어가 필요하다는 데 일치하므로 C2는 `resolved` — 파일럿이 이제 사전 등록되었으니 C1을 `robust`로 표시합니다: 못 박힌 kill 기준이 우리 런에서 C1을 관찰하고, 결론이 두 결과 각각의 행동을 명시합니다. 열린 crux가 남지 않았으니 신뢰도를 누르는 상한도 없습니다: 신뢰도는 `high`로 오르고 — 헤더에는 *robust to every open crux*가 적힙니다 — C1의 판독은 아직 medium인데도 그렇습니다. 레드팀은 fatal을 찾지 못하고 — `transfer` 렌즈가 인접 행들의 *transfers if*를 프레임에 맞춰 확인합니다 — 답은 다시 살아남습니다: **3세대**. 아직 answerable은 아닙니다: 진행 중인 파일럿이 요지를 바꿀 수 있으니까요.

파일럿 보고서가 `.raw/experiments-results/`에 안착하고, `reharm:root`로 `sources/` 페이지가 생깁니다. 다음 세션이 그것을 import합니다 — import 전용 세션이라 파기는 건너뛸 수 있습니다 — 그리고 **사전 등록된** 기준으로 판정합니다: 격차가 1% 안에 머물렀으니 CONFIRM — C1은 `resolved`, 원장의 `## Field Evidence`에는 결과가 성립한 조건(≤65B, 우리 데이터, 레이어 켬)과 함께 항목이 하나 붙고, 실험 노드는 `imported`로 넘어갑니다. 결론은 *≤65B 런에 안정적 임베딩 레이어와 함께 8-bit Adam 채택*이 되고, 레드팀은 fatal을 찾지 못합니다: **4세대**. 레드팀을 견뎠고, 결론을 뒤집을 열린 crux도, `**Unresolved:**` 줄도, 진행 중인 실험도 없습니다: answerable이고, 이제 결론은 *adopt*입니다.

## ⑨ 매듭짓고, 그걸 떠받쳤던 가지 치기 — `reharm:critique`

critique는 answerable한 답을 먼저 내놓습니다. 답에 따라 실행하고 D1을 매듭짓습니다: 행이 `settled`로 넘어갑니다(당신의 확인을 받아서 — 그 행은 당신 것이니까요). C1의 원장은 이제 매듭지은 결정에만 걸려 있으므로 가지치기 후보가 되고, 당신이 자릅니다: `status: pruned`, 본문 그대로, 세대 그대로, 들어오는 위키링크도 계속 해소되고, 잘라 낸 시점의 상태로 시작하는 한 줄 사유가 붙습니다 — 그래서 혹시 D1이 다시 열리면 그대로 되돌아옵니다.

## 세션 사이에 읽는 것

`index.md`(맨 위 **Questions** 표 — 질문마다의 결론, 신뢰도, 세대, 열린 crux — 그다음 crux 원장 통계), `hot.md`(방금 바뀐 것), `meta/evolution/E####.md`(왜 바뀌었는지 — `## Decision movement`가 결론이 움직였는지, 어떤 crux가 해소됐는지 말해 줍니다). 또는 `reharm:pushing`을 돌리면 대신 읽고 다음 수를 짚어 줍니다(read-only).
