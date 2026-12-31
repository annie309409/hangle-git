# 한글 Git (hangle-git)

> **지원 환경:** 이 도구는 **Windows의 Git Bash 전용**입니다. macOS, Linux, WSL 또는 다른
> 셸 환경은 지원하지 않습니다.

한글 Git 버전 1은 Git의 기본 작업을 한국어로 간단히 실행할 수 있는 CLI 패키지입니다.
커밋, 푸시, 당기기, 원본(기준) 브랜치에서 당기기, 브랜치 변경과 브랜치 목록 확인처럼
자주 쓰는 작업을 한글 명령으로 제공합니다. 복잡한 Git 작업을 자동화하기보다 일상적인
작업을 쉽게 실행하는 데 초점을 둡니다.

이 프로그램은 Git 명령 사용을 돕는 보조 도구이며 Git 자체를 대체하지 않습니다. 실제 작업은
설치된 Git을 호출하므로 Windows용 Git이 먼저 설치되어 있어야 합니다.

Git Bash에서 동작하며, Node.js나 npm 설치 없이 사용할 수 있습니다. 설치 스크립트가 명령을
`~/.bashrc`에 등록합니다.

> **주의:** 이 패키지는 충돌을 자동으로 해결하거나 충돌 처리 과정을 관리하지 않습니다.
> `푸시취소` 또는 `커밋취소` 사용 중 충돌이나 예상하지 못한 Git 상태가 발생할 수 있으니
> 작업 전 상태를 확인하고 신중하게 사용하세요. 충돌 해결과 그로 인한 변경사항에 대해서는
> 이 패키지가 책임지지 않습니다.

## 요구 사항

- Windows용 Git 설치 (Git Bash 포함)
- jsDelivr CDN 방식은 `curl` 명령 사용 가능
- `커밋`을 메시지 입력 창으로 실행하려면 VS Code와 PATH에 등록된 `code` 명령이 필요합니다.
- 커밋 메시지를 명령 인자로 전달하면 VS Code 없이도 커밋할 수 있습니다.

## 설치

다음 두 방법 중 하나를 선택해 설치하세요. 두 방법 모두 설치 후에는 다른 Git 저장소로
이동해 한글 명령을 사용할 수 있습니다.

### 방법 1: npm 패키지로 설치

Node.js와 npm이 설치되어 있을 때 사용합니다. 한글 Git을 사용할 프로젝트 폴더에서 실행합니다.

```bash
npm install hangle-git
source ./node_modules/hangle-git/install.sh
```

### 방법 2: jsDelivr CDN에서 직접 다운로드

Node.js와 npm 없이 설치할 수 있습니다. Git Bash에서 `curl` 명령을 사용할 수 있어야 합니다.

```bash
mkdir -p "$HOME/.hangle-git"
curl -fL https://cdn.jsdelivr.net/npm/hangle-git@latest/hangle-git.sh -o "$HOME/.hangle-git/hangle-git.sh"
curl -fL https://cdn.jsdelivr.net/npm/hangle-git@latest/install.sh -o "$HOME/.hangle-git/install.sh"
source "$HOME/.hangle-git/install.sh"
```

두 방법 모두 설치 스크립트가 한글 Git 명령을 `~/.bashrc`에 등록하고 현재 터미널에도
적용합니다. CDN 주소는 `hangle-git` 패키지가 npm에 게시된 뒤 사용할 수 있습니다.

### 업데이트

#### npm 패키지 설치를 선택한 경우

```bash
npm install hangle-git@latest
source ./node_modules/hangle-git/install.sh
```

#### jsDelivr CDN 설치를 선택한 경우

```bash
curl -fL https://cdn.jsdelivr.net/npm/hangle-git@latest/hangle-git.sh -o "$HOME/.hangle-git/hangle-git.sh"
curl -fL https://cdn.jsdelivr.net/npm/hangle-git@latest/install.sh -o "$HOME/.hangle-git/install.sh"
source "$HOME/.hangle-git/install.sh"
```

`install.sh`는 실행만 하는 대신 `source`해야 현재 터미널에도 함수가 등록됩니다.

## 기본 사용 순서

변경 파일을 stage하고 커밋한 뒤 원격 저장소에 push합니다.

```bash
cd /c/Users/<사용자이름>/프로젝트
추가 src/login.js
커밋 "로그인 오류 수정"
푸시
```

경로를 생략한 `추가`는 현재 디렉터리의 변경사항을 모두 stage합니다.

```bash
추가
커밋 "기능 추가"
푸시
```

## 명령어

| 명령 | 동작 |
|---|---|
| `추가 [경로...]` | 인자가 없으면 현재 디렉터리의 변경사항을 모두 stage하고, 경로가 있으면 지정한 경로만 stage합니다. |
| `추가취소 [경로...]` | stage된 변경을 해제합니다. 작업 파일 내용은 유지합니다. |
| `커밋 [메시지]` | stage된 변경을 커밋합니다. 메시지를 생략하면 VS Code에서 메시지를 입력합니다. |
| `커밋취소` | 가장 최근 커밋을 soft reset하고 변경사항을 stage 상태로 남깁니다. |
| `당기기 [브랜치]` | 인자가 없으면 현재 브랜치의 upstream을 pull합니다. 브랜치가 있으면 `origin`에서 해당 브랜치를 pull합니다. |
| `루트당기기` | 현재 브랜치의 원본 정보가 있으면 같은 저장소의 기준 브랜치를 pull합니다. 기준 정보를 찾지 못하거나 다른 저장소를 가리키면 현재 upstream을 pull합니다. |
| `브랜치` | 로컬·원격 브랜치 목록을 이름순으로 표시합니다. |
| `브랜치변경` | 방향키로 브랜치를 선택해 전환합니다. |
| `브랜치삭제` | 선택한 로컬 또는 원격 브랜치를 삭제합니다. |
| `푸시 [브랜치]` | 인자가 없으면 현재 upstream으로 push하고, 브랜치가 있으면 `origin`으로 push합니다. |
| `푸시취소` | 가장 최근 원격 커밋을 제거하거나, revert 커밋을 만들어 원격에 push합니다. |

### 추가와 추가 취소

```bash
# 파일 하나만 stage
추가 src/app.js

# 여러 경로 stage
추가 src/app.js README.md

# 현재 디렉터리 전체 stage
추가

# stage 취소 (파일 내용은 남음)
추가취소 src/app.js
```

### 커밋

메시지를 인자로 전달하면 바로 커밋합니다.

```bash
추가 src/login.js
커밋 "로그인 오류 수정"
```

메시지를 생략하면 VS Code에서 `.git/COMMIT_EDITMSG`를 엽니다. 메시지를 입력하고
저장하면 자동으로 커밋됩니다. 이 버전은 **저장 후 커밋 메시지 탭을 자동으로 닫지
않으므로 직접 닫아야 합니다.** 저장 전에 취소하려면 터미널에서 `Ctrl+C`를 누릅니다.

```text
$ 커밋
VS Code에서 커밋 메시지를 입력하고 저장하세요.
저장되면 자동으로 커밋합니다.

# VS Code 편집창에 메시지를 쓰고 Ctrl+S
커밋이 완료되었습니다.
```

### 가져오기와 루트 가져오기

```bash
# 현재 브랜치의 upstream 가져오기
당기기

# origin의 main 브랜치를 현재 브랜치로 가져오기
당기기 main

# 현재 브랜치의 기준 브랜치를 가져오기
루트당기기
```

`루트당기기`는 현재 브랜치의 `branch.<브랜치>.github-pr-base-branch` 설정을 확인합니다.
그 값이 현재 저장소의 원격과 일치하면 지정된 기준 브랜치를 가져옵니다. 설정이 없거나
기준 저장소가 다른 저장소라면 현재 브랜치의 upstream만 가져옵니다. Git은 브랜치가
어느 브랜치에서 만들어졌는지 항상 기록하지 않으므로, 기준 정보가 없을 때 임의로
`main`이나 `master`를 추측하지 않습니다.

### 브랜치

```bash
브랜치
브랜치변경
브랜치삭제
```

`브랜치`는 같은 이름의 로컬·원격 브랜치를 한 항목으로 합쳐 `[로컬/원격]`으로 표시하고,
현재 브랜치에는 `[활성화]`를 표시합니다. 원격 목록은 마지막 fetch 시점 기준입니다.

`브랜치변경`과 `브랜치삭제` 메뉴는 방향키로 이동하고 Enter로 선택하며 `q`로 취소합니다.
현재 브랜치는 변경할 수 없고, 로컬 브랜치 삭제 목록에서도 제외됩니다. 다만 같은 이름의
원격 브랜치는 원격 삭제 목록에서 선택할 수 있습니다. 원격 전용 브랜치로 전환하면 추적 로컬
브랜치를 만들고, 로컬 브랜치는 Git이 병합된 상태라고 판단할 때만 삭제합니다.
원격 브랜치를 삭제할 때는 `y` 또는 `Y`로 확인합니다. 원격 삭제는 다른 사람의 clone에
자동 반영되지 않습니다.

### 푸시와 푸시 취소

```bash
# 현재 upstream으로 push
푸시

# origin의 main으로 push
푸시 main

# 푸시 취소 메뉴
푸시취소
```

`푸시취소`는 현재 브랜치의 HEAD가 upstream의 최신 커밋과 같을 때 사용할 수 있습니다.

```text
취소할 push 방식을 선택하세요.
1. 아예 흔적도 없이 지워버리기
2. 커밋을 취소한 흔적을 남기고 지우기
0. 취소
```

- `1`은 `--force-with-lease`로 원격의 마지막 커밋을 제거하고, 변경사항은 로컬에서 stage
  상태로 남깁니다. 다른 사람이 이미 받은 clone이나 reflog 기록까지 지우지는 않습니다.
- `2`는 마지막 커밋을 `git revert`하고 취소 커밋을 push합니다. 원본 커밋은 기록에 남습니다.
  되돌리는 과정에서 충돌이 나면 자동으로 해결하지 않으므로, Git 안내에 따라 직접 해결하거나
  `git revert --abort`로 취소해야 합니다.

`커밋취소`는 아직 push하지 않은 가장 최근 커밋에 사용하세요. 커밋과 메시지는 로컬 기록에서
빠지고 변경사항은 stage 상태로 남습니다. 이미 push한 커밋을 되돌리려면 `푸시취소`를
사용하세요.

## 문제가 생겼을 때

- `not a git repository`: 프로젝트 폴더로 이동한 뒤 명령을 다시 실행합니다.
- push가 거부됨: 먼저 `당기기` 또는 `루트당기기`로 필요한 변경을 가져오고 다시 push합니다.
- pull 중 충돌: `git status`로 충돌 파일을 확인하고 파일을 직접 수정한 다음 `git add <경로>`와
  pull/rebase에서 안내한 continue 또는 abort 명령으로 작업을 마무리합니다.
