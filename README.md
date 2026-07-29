# 내 컴퓨터에 개발자용 작업실 꾸미기

## 1. 프로젝트 개요

터미널, Docker, Git/GitHub를 이용하여 재현 가능한 개발 워크스테이션을 구성하는 프로젝트다. 모든 실습은 CLI로 수행하고, 실행 명령과 결과를 문서 및 로그로 남긴다.

- GitHub 저장소: [djfksjd/codyssey_1-1](https://github.com/djfksjd/codyssey_1-1)
- 공개 범위: Public
- 기본 브랜치: `main`
- 진행 계획: [docs/PLAN.md](docs/PLAN.md)
- Docker 명령어 참고: [docs/도커명령어.md](docs/도커명령어.md)

## 2. 수행 체크리스트

- [x] 터미널 기본 조작
- [ ] 파일과 디렉토리 권한 변경
- [x] 실행 환경 및 Docker 버전 확인
- [ ] Docker 엔진 동작 점검
- [ ] Docker 이미지와 컨테이너 기본 운영
- [ ] Dockerfile 기반 커스텀 이미지 제작
- [ ] 포트 매핑 접속 검증
- [ ] 바인드 마운트 변경 반영 검증
- [ ] Docker 볼륨 영속성 검증
- [x] Git 사용자 정보 및 기본 브랜치 설정
- [x] 공개 GitHub 저장소 생성 및 원격 연결
- [x] `main` 브랜치 Ruleset 적용
- [x] VSCode GitHub 로그인
- [x] VSCode 연동 화면 캡처 및 첨부
- [ ] 트러블슈팅 2건 이상 정리

## 3. 실행 환경

### 3-1. 환경 요약

| 항목 | 확인 결과 |
|---|---|
| OS | macOS 15.7.4 |
| 커널 | Darwin 24.6.0, x86_64 |
| Shell | zsh (`/bin/zsh`) |
| 컨테이너 실행 환경 | OrbStack 2.2.1 |
| Docker | 29.4.0, build 9d7ad9f |
| Docker Compose | v5.1.2 |
| Git | 2.53.0 |
| 작업 디렉토리 | `내_컴퓨터에_개발자용_작업실_꾸미기` |

호스트명과 사용자 홈 디렉토리를 포함한 전체 절대 경로는 특정 PC에 종속되므로 문서에서는 저장소 디렉토리 이름만 기록했다. 저장소를 내려받은 사용자는 자신의 클론 위치에서 동일한 명령을 실행하면 된다.

### 3-2. 확인 명령과 결과

현재 작업 디렉토리를 확인했다.

```bash
pwd
```

```text
<사용자별 경로>/내_컴퓨터에_개발자용_작업실_꾸미기
```

운영체제와 CPU 아키텍처를 확인했다.

```bash
uname -a
sw_vers
```

```text
Darwin Kernel Version 24.6.0
RELEASE_X86_64 x86_64

ProductName:    macOS
ProductVersion: 15.7.4
BuildVersion:   24G517
```

현재 로그인 셸을 확인했다.

```bash
echo "$SHELL"
```

```text
/bin/zsh
```

OrbStack과 Docker 도구의 버전을 확인했다.

```bash
orb version
docker --version
docker compose version
```

```text
OrbStack Version: 2.2.1
Docker version 29.4.0, build 9d7ad9f
Docker Compose version v5.1.2
```

Git 버전을 확인했다.

```bash
git --version
```

```text
git version 2.53.0
```

버전 명령은 각 도구가 설치되어 CLI에서 실행 가능한지를 확인한다. Docker 엔진이 실제로 동작하는지는 이후 `docker info`와 `docker run --rm hello-world`로 별도 검증한다.

전체 실행 기록: [docs/logs/01-environment.txt](docs/logs/01-environment.txt)

## 4. Git과 GitHub 환경 구성

### 4-1. Git과 GitHub의 역할

Git은 내 컴퓨터에서 파일의 변경 이력을 기록하고 브랜치와 커밋을 관리하는 **로컬 버전 관리 도구**다. GitHub는 Git 저장소를 원격에 보관하고, Pull Request와 리뷰 같은 기능으로 협업할 수 있게 하는 **원격 협업 플랫폼**이다.

이번 실습에서는 로컬 Git 저장소를 만든 다음 GitHub의 공개 저장소와 연결했다. 이후 `main` 브랜치에 보호 규칙을 적용하여 직접 변경하는 대신 작업 브랜치와 Pull Request를 사용하도록 구성했다.

### 4-2. GitHub CLI 설치 및 인증

시스템 Homebrew 경로에 쓰기 권한이 없어 일반적인 `brew install gh` 방식으로 설치하지 못했다. 시스템 권한을 변경하지 않고 GitHub CLI 공식 바이너리를 사용자 경로인 `$HOME/.local/bin`에 설치했다.

```bash
export PATH="$HOME/.local/bin:$PATH"
gh --version
gh auth login --hostname github.com --git-protocol https --web
gh auth status
```

핵심 확인 결과:

```text
gh version 2.96.0
Authentication complete.
Logged in to github.com account djfksjd
Git operations protocol: https
```

일회용 인증 코드와 토큰 값은 보안을 위해 기록하지 않았다.

### 4-3. Git 사용자 정보와 기본 브랜치 설정

```bash
git config --global user.name "djfksjd"
git config --global user.email "<공개 가능한 이메일>"
git config --global init.defaultBranch main

git config --get user.name
git config --get user.email
git config --get init.defaultBranch
```

확인 결과:

```text
djfksjd
<개인정보 보호를 위해 이메일 생략>
main
```

Git 사용자 정보는 커밋 작성자를 나타낸다. `init.defaultBranch main` 설정은 앞으로 새 저장소를 초기화할 때 기본 브랜치 이름을 `main`으로 사용하게 한다.

### 4-4. 로컬 저장소 초기화와 최초 커밋

처음에는 파일을 스테이징하지 않고 커밋을 시도하여 다음 메시지가 표시됐다.

```text
nothing added to commit but untracked files present
```

Git은 작업 폴더의 모든 파일을 자동으로 커밋하지 않는다. 먼저 `git add`로 커밋 대상 파일을 스테이징해야 한다.

```bash
git add README.md Dockerfile .dockerignore .gitignore docs
git status
git commit -m "chore: initialize developer workspace project"
```

결과:

```text
[main (root-commit) 0b68616] chore: initialize developer workspace project
6 files changed, 1113 insertions(+)
```

이 과정을 통해 다음 세 가지 Git 영역을 확인했다.

1. 작업 디렉토리: 현재 수정 중인 파일
2. 스테이징 영역: 다음 커밋에 포함하기로 선택한 변경
3. 저장소: 커밋으로 확정된 변경 이력

### 4-5. 공개 GitHub 저장소 생성 및 연결

```bash
GH_REPO_NAME="codyssey_1-1"

gh repo create "$GH_REPO_NAME" \
  --public \
  --source=. \
  --remote=origin \
  --push
```

핵심 결과:

```text
Created repository djfksjd/codyssey_1-1 on github.com
Added remote https://github.com/djfksjd/codyssey_1-1.git
HEAD -> main
branch 'main' set up to track 'origin/main'
```

연결 상태는 다음 명령으로 다시 확인했다.

```bash
git remote -v
git branch -vv
```

```text
origin  https://github.com/djfksjd/codyssey_1-1.git (fetch)
origin  https://github.com/djfksjd/codyssey_1-1.git (push)
main [origin/main]
```

`origin`은 로컬 저장소가 연결된 기본 원격 저장소의 관례적인 이름이다. `origin/main`은 GitHub에 있는 원격 `main` 브랜치를 나타낸다.

### 4-6. VSCode와 GitHub 연동 증거

VSCode Git Graph에서 로컬 `main` 브랜치와 원격 추적 브랜치 `origin/main`, 두 개의 커밋 이력을 확인했다. 이를 통해 VSCode가 현재 Git 저장소를 인식하고 있으며 로컬 브랜치가 GitHub 원격 브랜치와 연결되어 있음을 확인할 수 있다.

![VSCode에서 확인한 main과 origin/main 연결](docs/images/github-vscode.png)

### 4-7. `main` 브랜치 Ruleset 적용

GitHub 계정과 현재 저장소 이름을 명령으로 조회한 뒤 Ruleset을 생성했다.

```bash
GH_OWNER_NAME=$(gh api user --jq '.login')
GH_REPO_NAME=$(gh repo view --json name --jq '.name')

echo "$GH_OWNER_NAME/$GH_REPO_NAME"
```

```text
djfksjd/codyssey_1-1
```

Ruleset에는 다음 규칙을 적용했다.

| 규칙 | 목적 |
|---|---|
| 브랜치 삭제 금지 | 실수로 `main`을 삭제하는 상황 방지 |
| 강제 푸시 금지 | 이미 공유된 커밋 기록이 강제로 변경되는 상황 방지 |
| 선형 기록 요구 | 불필요한 병합 커밋을 줄이고 이력을 읽기 쉽게 유지 |
| Pull Request 요구 | 변경 내용을 검토 가능한 단위로 병합 |
| 리뷰 대화 해결 요구 | 해결되지 않은 리뷰 의견을 남긴 채 병합하는 상황 방지 |
| 승인 요구 0명 | 개인 과제이므로 외부 승인자가 없어도 PR 병합 가능 |

생성 결과:

```text
Ruleset ID: 19972470
Name: Protect main branch
Target: branch
Enforcement: active
Source: djfksjd/codyssey_1-1
Current user can bypass: never
```

적용 여부는 다음 명령으로 검증했다.

```bash
gh api "/repos/$GH_OWNER_NAME/$GH_REPO_NAME/rulesets" \
  --jq '.[] | {id, name, enforcement, target}'
```

```json
{
  "enforcement": "active",
  "id": 19972470,
  "name": "Protect main branch",
  "target": "branch"
}
```

Ruleset 설정 화면: [Protect main branch](https://github.com/djfksjd/codyssey_1-1/rules/19972470)

### 4-8. 앞으로 사용할 작업 흐름

Ruleset 적용 후에는 `main`에 직접 푸시하지 않고 작업 브랜치에서 변경한 다음 Pull Request로 병합한다.

```bash
git switch -c docs/add-workstation-evidence
git add .
git commit -m "docs: add workstation mission evidence"
git push -u origin docs/add-workstation-evidence
gh pr create --fill
```

작업 흐름:

```text
main에서 작업 브랜치 생성
→ 파일 수정
→ 스테이징 및 커밋
→ 원격 작업 브랜치로 푸시
→ Pull Request 생성
→ 확인 후 main에 병합
```

## 5. 터미널 기본 조작

### 5-1. 실습 목적

프로젝트 파일을 실수로 손상하지 않도록 `practice/terminal/`을 별도의 연습 공간으로 사용했다. 이 공간에서 현재 위치와 디렉토리 목록을 확인하고, 파일과 디렉토리의 생성·복사·이동·이름 변경·삭제를 수행했다.

### 5-2. 절대 경로와 상대 경로

절대 경로는 파일 시스템의 루트부터 대상까지 전체 위치를 표현한다.

```text
<사용자별 경로>/내_컴퓨터에_개발자용_작업실_꾸미기/practice/terminal
```

상대 경로는 현재 작업 디렉토리를 기준으로 대상 위치를 표현한다. `practice/terminal`에서 `source/hello.txt`는 현재 위치 아래의 `source` 디렉토리에 있는 파일을 의미한다.

```text
source/hello.txt
```

상대 경로를 사용하면 저장소를 다른 위치에 내려받아도 같은 명령을 사용할 수 있어 재현성에 유리하다.

### 5-3. 디렉토리 생성과 이동

`mkdir -p`로 중간 디렉토리를 포함한 실습 구조를 생성하고 `cd`로 이동했다.

```bash
mkdir -p practice/terminal/source
cd practice/terminal
pwd
ls -la
```

핵심 결과:

```text
<사용자별 경로>/내_컴퓨터에_개발자용_작업실_꾸미기/practice/terminal

.
..
source
```

- `mkdir -p`는 필요한 상위 디렉토리가 없어도 함께 생성한다.
- `pwd`는 현재 작업 디렉토리의 절대 경로를 출력한다.
- `ls -la`의 `-l`은 상세 정보를, `-a`는 `.`과 `..`을 포함한 숨김 항목을 표시한다.

### 5-4. 파일 생성, 내용 작성 및 확인

```bash
touch source/hello.txt
printf 'developer workspace\n' > source/hello.txt
cat source/hello.txt
```

```text
developer workspace
```

- `touch`는 파일이 없으면 빈 파일을 생성한다.
- `>`는 명령 출력을 파일에 덮어쓴다.
- `printf`는 지정한 문자열을 출력한다.
- `cat`은 파일 내용을 터미널에 출력한다.

### 5-5. 복사, 이동 및 이름 변경

```bash
cp source/hello.txt copied.txt
mv copied.txt renamed.txt
```

- `cp`로 `hello.txt`의 내용을 가진 `copied.txt`를 만들었다.
- 같은 디렉토리에서 `mv`를 사용하여 `copied.txt`를 `renamed.txt`로 변경했다.
- `mv`는 경로가 달라지면 파일 이동, 같은 위치에서 이름이 달라지면 이름 변경 역할을 한다.

### 5-6. 파일과 디렉토리 삭제

```bash
mkdir empty-directory
rmdir empty-directory
rm renamed.txt
cd ../..
```

- `rmdir`은 비어 있는 디렉토리만 삭제한다.
- `rm`은 파일을 삭제한다.
- `cd ../..`에서 `..`은 상위 디렉토리를 의미하므로 두 단계 위인 저장소 루트로 이동한다.
- 삭제 명령은 복구가 어려울 수 있으므로 실습 전 `pwd`와 `ls`로 대상을 확인한다.

### 5-7. 실습 결과

최종적으로 `practice/terminal/source/hello.txt`가 남았다. 복사본과 이름을 변경한 파일, 빈 디렉토리는 삭제되어 명령이 의도대로 동작했음을 확인했다.

전체 실행 기록: [docs/logs/02-terminal.txt](docs/logs/02-terminal.txt)

## 6. 상세 로그

- [실행 환경 확인 로그](docs/logs/01-environment.txt)
- [터미널 기본 조작 로그](docs/logs/02-terminal.txt)
- [Git/GitHub 설정 및 Ruleset 로그](docs/logs/09-git.txt)
