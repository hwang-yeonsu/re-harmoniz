# re:Harmoniz

[English](README.md) · **한국어**

[![최신 버전](https://img.shields.io/github/v/release/hwang-yeonsu/re-harmoniz?label=version&sort=semver&color=blue)](https://github.com/hwang-yeonsu/re-harmoniz/releases)

> **실무 질문에 답하는 리서치 루프** — Claude Code 플러그인 (`reharm`).

"*우리 학습 런에서 8-bit Adam으로 바꿀까?*"처럼 결정해야 할 질문을 주세요. reharm은 첫날 잠정 답을 쓰고, 그 답대로 움직여도 될 때까지 세션마다 답을 고쳐 나갑니다.

1. **답부터 씁니다.** 깊이 조사하기 전에 답을 먼저 쓰고, 그 답을 뒤집을 수 있는 불확실한 점 몇 가지를 추립니다. 이것을 **crux**라고 부릅니다.
2. **crux를 하나씩 조사합니다.** 세션마다 가장 중요한 crux 하나를 파고, 답을 고칩니다.
3. **고친 답을 공격합니다.** 서로 격리된 검토자들이 그 답대로 했을 때 실패할 길을 찾습니다. 찾아낸 문제는 결론을 바꾸거나, 결론에 조건으로 붙습니다. 문제를 피하려고 질문을 줄이지는 않습니다.

답은 내 폴더에 있는 Markdown 한 페이지입니다. 첫머리는 이렇게 생겼습니다(열 일부는 생략).

> **Bottom line:** Adopt-if — 우리 규모에서 품질이 유지되면 ≤65B 런을 8-bit Adam으로 전환. 다음: C1 조사.\
> **Expected gain:** 옵티마이저 메모리가 파라미터 10억 개당 8 GB에서 2 GB로 줄어듦 (숫자 형식에서 계산한 값, 우리 런에서는 아직 측정 안 함)\
> **Confidence:** low — C1에 묶여 있음
>
> | ID | Crux | 결론을 어떻게 바꾸나 | 다음 단계 |
> |---|---|---|---|
> | C1 | 우리 같은 런에서 8-bit가 32-bit만큼 품질이 나오는가? | 예 → 전환; 아니오 → 32-bit 유지 | dig (조사로 풀기) |
> | C2 | 우리 모델에 안정적 임베딩 레이어가 필요한가? | 예 → 그 레이어를 켜고 전환; 아니오 → 없이 전환 | dig (조사로 풀기) |
> | C3 | 메모리를 아끼는 대신 eval loss 격차를 얼마까지 감수할까? | 어느 정도는 → 격차가 그 안이면 전환; 전혀 안 됨 → 32-bit 유지 | ruling (**당신이 결정**) |

**Confidence**는 근거가 얼마나 확실한지가 아니라, 이 답대로 움직여도 되는 정도를 뜻합니다. 여기서는 C1이 풀릴 때까지 low에 머뭅니다.

## 빠른 시작

### 1. 설치

Claude Code와 Python 3.10 이상이 필요합니다(`python3 --version`으로 확인). 프로젝트 루트 폴더에서 실행하세요.

```bash
claude plugin marketplace add hwang-yeonsu/re-harmoniz
claude plugin install reharm@re-harmoniz --scope project
```

`--scope project`로 설치하면 바로 이 폴더에서 `claude`를 켰을 때만 reharm이 동작합니다. 하위 폴더에서 켜면 명령이 나오지 않습니다. 모든 프로젝트에서 쓰려면 이 옵션을 빼세요.

### 2. 답 받기

그 폴더에서 `claude`를 켜고 하나씩 실행합니다.

| | 실행할 명령 | 얻는 것 | 당신에게 묻는 것 |
|---|---|---|---|
| 1 | `/reharm:root Research_optimizers <URL 또는 파일>` | 자료가 정리된 연구 폴더(*스코프*) | 이 연구가 답해야 할 질문 |
| 2 | `/reharm:voicing D1` | 첫 번째 질문 `D1`의 첫 답 | 당신만 아는 상황 |
| 3 | `/reharm:reharmonization` | crux 하나를 조사하고, 고치고, 공격까지 마친 답 | 어떤 crux를 다룰지 |
| 4 | `/reharm:critique` | 당신의 결정이 반영된 기록 | 당신이 내려야 할 판정 (하나씩) |

대부분의 명령은 끝날 때 다음 명령을 알려 주니 그대로 따라가면 됩니다. 보통은 다시 3번이고, 당신이 정할 일이 있으면 4번입니다. reharm이 답을 **answerable**이라고 하면 조사는 끝난 것입니다. 공격을 견뎠고, 답을 뒤집을 만한 것이 더는 남지 않았다는 뜻입니다. 그때 `/reharm:critique`로 질문을 매듭지으세요.

- **다음에 뭘 할지 모르겠다면** `/reharm:pushing`을 실행하세요. 지금 상태를 읽기만 하고, 다음 명령을 알려 줍니다.
- **질문 없이 주제만 있다면** 1번을 폴더 이름만 넣어 실행한 다음 `/reharm:voicing <주제>`를 실행하세요. 질문 후보를 3~7개 제안하고, 당신이 고릅니다.
- **비공개 자료라면** 2번 전에 스코프의 `CLAUDE.md`에서 `Web search: disabled`로 바꾸세요. 그러면 스코프 안에 있는 자료만 씁니다.

### 3. 결과 읽기

```
Research_optimizers/
├── CLAUDE.md             # 질문 목록(D1, D2, …)과 설정
├── .raw/                 # 넣은 자료의 원본
└── wiki/
    ├── index.md          # ★ 여기부터: 질문마다 결론, 신뢰도, 남은 crux
    ├── hot.md            # 가장 최근에 바뀐 것
    ├── deliverables/     # 답. 질문마다 한 페이지
    ├── sources/          # 자료마다 한 페이지. 각 질문에 어떤 의미인지 적힘
    └── meta/evolution/   # 세션 보고서: 답이 왜 바뀌었는지
```

전부 평범한 Markdown이라 저장소 안이든 Obsidian vault든 어디에 두어도 됩니다. 답은 당신이 쓰는 언어로 쓰이고, 섹션 제목만 도구가 찾을 수 있게 영어로 남습니다.

## 당신만 결정하는 것

명령을 직접 실행할 때는 reharm이 제안하고 당신이 결정합니다. 자율 루프는 [더 많은 것을 스스로 정하지만](#자동으로-돌리기), 그때도 아래 일은 당신 몫으로 남깁니다.

- 어떤 질문에 답할지 고르기, 질문을 매듭짓기
- 가치관이나 위험을 감수하는 정도에 달린 crux 판정하기
- 질문 자체를 바꾸거나 고쳐 쓰기
- 운영 환경 배포처럼 당신만 할 수 있는 일 실행하기

기다리는 일은 `/reharm:critique`가 모아서 보여 줍니다.

## 필요할 때 쓰는 명령

| 이럴 때 | 실행할 명령 | 알아 둘 점 |
|---|---|---|
| 직접 재 보거나 시범 운영을 해야만 풀리는 crux가 있을 때 | `/reharm:experiment-design D1/C1` | 채택 기준과 중단 기준을 먼저 못 박고, 코드는 실행하지 않습니다. 실행은 당신이 시작하고, 나온 보고서는 `/reharm:root`로 넣습니다. |
| 인접 분야에서 아이디어를 빌리고 싶을 때 | `/reharm:modal-interchange D1` | 다른 스코프에서 빌리려면 두 스코프를 모두 적습니다. 내 스코프가 먼저입니다: `/reharm:modal-interchange Research_optimizers Research_serving D1` |
| 새 자료나 판정이 아직 답에 반영되지 않았을 때 | `/reharm:ensemble D1` | 새로 조사하지 않고, 스코프에 이미 있는 내용으로 답을 고쳐 씁니다. |

## 자동으로 돌리기

```
/reharm:loop-setup
```

설정 몇 가지를 묻고, 위의 단계들을 알아서 이어 갑니다. **평소의 선택은 루프가 대신합니다.** 어떤 crux를 다룰지, 엇갈리는 근거를 어떻게 볼지, 더는 쓰지 않을 근거 페이지(*claim*)가 무엇인지까지 스스로 정합니다. 모두 기록에 남고 되돌릴 수 있습니다.

당신이 결정할 일만 남으면 멈추고 그 목록을 보여 줍니다. `/reharm:critique`로 답한 뒤 `/loop`을 입력하면 이어서 돕니다.

자리를 비우기 전에 확인하세요.

- **세션은 열어 두고 컴퓨터는 켜 두세요.** 루프는 Claude Code 세션 안에서 돕니다.
- **auto 모드로 돌리거나, 필요한 도구를 미리 허용하세요.** 권한을 묻는 창이 뜨면 누군가 답할 때까지 멈춥니다.
- **한도를 정하세요.** `MAX_ITERS`가 한 번 돌릴 때의 단계 수를 제한하고, 비용도 그만큼 제한됩니다. 시험 삼아 10단계를 돌렸을 때 약 30분, $12가 들었습니다(API 가격, Sonnet).
- **실험은 `RUN_EXPERIMENTS: yes`일 때만 실행합니다.** 아니면 설계만 하고 당신에게 넘깁니다.
- **중간에 멈추려면 멈추라고 말하세요.** `/compact`는 괜찮지만 `/clear`는 루프를 끝냅니다.

자세한 내용은 [자율 루프 가이드](templates/loop.guide.ko.md)에 있습니다.

## 업데이트

두 명령을 모두 실행한 뒤 Claude Code를 다시 시작하세요. 두 번째만 실행하면 새 버전을 찾지 못합니다.

```bash
claude plugin marketplace update re-harmoniz
claude plugin update reharm@re-harmoniz
```

자율 루프를 쓴다면 다음번에는 `/loop` 대신 `/reharm:loop-setup`으로 시작하세요. 설정은 그대로 두고 루프 파일만 새로 쓴 뒤, 바로 루프를 켭니다.

**1.x에서 올라온다면** 열린 질문마다 `/reharm:voicing D1`도 실행하세요. 새 답 페이지를 쓰거나, 예전 답을 그 자리에서 변환합니다. 스코프에 아직 질문이 없다면 `/reharm:voicing <주제>`가 후보를 제안합니다. 기존 파일은 그대로 쓸 수 있습니다. 바뀐 내용과, 드물지만 확인이 필요한 두 가지 경우는 [`CHANGELOG.md`](CHANGELOG.md)(영어)에 있습니다.

## 더 읽을거리

- [언제 어떤 명령을 쓰나](docs/SKILLS.ko.md): 명령마다 하는 일과 건드리지 않는 것
- [전체 예시](docs/WALKTHROUGH.ko.md): 질문 하나가 첫 자료부터 매듭까지, 스킬 여덟 개를 모두 거치는 과정
- [자율 루프 가이드](templates/loop.guide.ko.md): 동작 방식, 안전장치, 한계
- [`EVOLUTION.md`](EVOLUTION.md): 프로토콜 전체를 담은 파일 하나 (영어)

이름은 *re·search* + *re·harmoniz·ation*입니다. 음악에서 재화성은 멜로디를 그대로 두고 아래의 화성을 다시 짜는 일입니다. 여기서는 질문이 멜로디이고 답이 화성입니다.
