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
- [x] 파일과 디렉토리 권한 변경
- [x] 실행 환경 및 Docker 버전 확인
- [x] Docker 엔진 동작 점검
- [x] Docker 이미지와 컨테이너 기본 운영
- [x] Dockerfile 기반 커스텀 이미지 제작
- [x] 포트 매핑 접속 검증
- [x] 바인드 마운트 변경 반영 검증
- [x] Docker 볼륨 영속성 검증
- [x] Git 사용자 정보 및 기본 브랜치 설정
- [x] 공개 GitHub 저장소 생성 및 원격 연결
- [x] `main` 브랜치 Ruleset 적용
- [x] VSCode GitHub 로그인
- [x] VSCode 연동 화면 캡처 및 첨부
- [x] 트러블슈팅 2건 이상 정리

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

## 6. 파일과 디렉토리 권한

### 6-1. 권한 표기 방법

macOS와 Linux에서는 파일과 디렉토리의 권한을 소유자, 그룹, 기타 사용자 순서로 표시한다.

| 권한 | 숫자 | 파일에서의 의미 | 디렉토리에서의 의미 |
|---|---:|---|---|
| `r` | 4 | 파일 내용 읽기 | 내부 항목 목록 확인 |
| `w` | 2 | 파일 내용 수정 | 내부 항목 생성·삭제 |
| `x` | 1 | 파일 실행 | 디렉토리 진입 |

숫자 권한은 각 권한 값을 더해서 계산한다.

- `755` = `rwxr-xr-x`: 소유자는 읽기·쓰기·실행, 그룹과 기타 사용자는 읽기·실행
- `644` = `rw-r--r--`: 소유자는 읽기·쓰기, 그룹과 기타 사용자는 읽기

### 6-2. 실습 파일과 디렉토리 생성

```bash
mkdir -p practice/permissions/sample-dir
touch practice/permissions/sample.txt
```

초기 권한을 확인했다.

```bash
ls -ld practice/permissions/sample-dir
ls -l practice/permissions/sample.txt
```

```text
drwxr-xr-x ... practice/permissions/sample-dir
-rw-r--r-- ... practice/permissions/sample.txt
```

`ls -ld`는 디렉토리 안의 목록이 아니라 디렉토리 자체의 정보를 표시한다. 파일은 `ls -l`로 상세 권한을 확인했다.

### 6-3. 파일 권한 변경

파일에 실행 권한을 추가하기 위해 `755`로 변경했다.

```bash
chmod 755 practice/permissions/sample.txt
ls -l practice/permissions/sample.txt
```

```text
-rwxr-xr-x ... practice/permissions/sample.txt
```

다시 일반 문서 파일에 적합한 `644`로 변경했다.

```bash
chmod 644 practice/permissions/sample.txt
ls -l practice/permissions/sample.txt
```

```text
-rw-r--r-- ... practice/permissions/sample.txt
```

이 결과를 통해 `chmod 755`가 실행 권한 `x`를 추가하고, `chmod 644`가 실행 권한을 제거하는 것을 확인했다. `sample.txt`는 실행 프로그램이 아닌 빈 문서이므로 최종 권한은 `644`로 유지했다.

### 6-4. 디렉토리 권한 변경

`sample-dir`은 생성 직후부터 `755`였기 때문에 다시 `chmod 755`를 실행해도 표시가 달라지지 않았다.

```text
drwxr-xr-x ... practice/permissions/sample-dir
```

변경 전후를 명확히 비교하기 위해 소유자만 접근할 수 있는 `700`으로 변경한 뒤 다시 `755`로 복구했다.

```bash
chmod 700 practice/permissions/sample-dir
ls -ld practice/permissions/sample-dir

chmod 755 practice/permissions/sample-dir
ls -ld practice/permissions/sample-dir
```

```text
drwx------ ... practice/permissions/sample-dir
drwxr-xr-x ... practice/permissions/sample-dir
```

- `700`은 소유자만 읽기·쓰기·진입할 수 있다.
- `755`는 소유자가 모든 권한을 가지고, 그룹과 기타 사용자는 읽기와 진입이 가능하다.
- 디렉토리의 `x`는 프로그램 실행이 아니라 해당 디렉토리 안으로 진입하고 내부 경로에 접근할 수 있는 권한이다.
- 실습 후 파일은 `644`, 디렉토리는 `755`로 유지했다.

### 6-5. 트러블슈팅 — 잘못된 디렉토리 경로

- 문제: `ls` 명령이 `No such file or directory` 오류를 반환했다.
- 원인 가설: 실제 디렉토리 이름과 명령에 입력한 경로가 다르다.
- 확인: 생성 명령에는 `practice/permissions`를 사용했지만 조회 명령에는 `practice/permission`을 사용했다.
- 해결: 끝에 `s`가 포함된 정확한 경로로 다시 실행했다.

```bash
ls -ld practice/permission/sample-dir
```

```text
ls: practice/permission/sample-dir: No such file or directory
```

수정한 명령:

```bash
ls -ld practice/permissions/sample-dir
```

```text
drwxr-xr-x ... practice/permissions/sample-dir
```

경로 오류가 발생하면 `pwd`, `ls`, 자동 완성 기능을 이용해 현재 위치와 실제 이름을 확인해야 한다.

전체 실행 기록: [docs/logs/03-permissions.txt](docs/logs/03-permissions.txt)

## 7. OrbStack과 Docker 기본 운영

### 7-1. OrbStack 및 Docker 엔진 점검

서울캠퍼스 환경에서는 sudo 권한 없이 Docker Engine을 사용하기 위해 OrbStack을 실행했다.

```bash
orb status
docker context ls
docker --version
docker info
```

핵심 결과:

```text
OrbStack: Running
Active Docker context: orbstack
Docker Client: 29.4.0
Docker Server: 29.4.0
Operating System: OrbStack
OSType: linux
Architecture: x86_64
Storage Driver: overlayfs
```

`docker info`에서 Client와 Server 정보가 모두 출력됐으므로 Docker CLI가 OrbStack의 Docker Engine과 정상적으로 통신하고 있음을 확인했다. 전체 출력에 포함된 개인 경로, 엔진 ID, 프록시 세부 정보는 공개 문서에서 제외했다.

전체 점검 로그: [docs/logs/04-docker-check.txt](docs/logs/04-docker-check.txt)

### 7-2. hello-world 실행

```bash
docker run --rm hello-world
```

```text
Unable to find image 'hello-world:latest' locally
Status: Downloaded newer image for hello-world:latest
Hello from Docker!
This message shows that your installation appears to be working correctly.
```

실행 흐름:

1. Docker Client가 Docker Engine에 실행을 요청했다.
2. 로컬에 이미지가 없어 Docker Hub에서 `hello-world` 이미지를 내려받았다.
3. 이미지로 새 컨테이너를 만들었다.
4. 컨테이너가 메시지를 출력했다.
5. 주 프로세스 종료 후 `--rm` 옵션에 의해 컨테이너가 자동 삭제됐다.

이미지는 남지만 컨테이너는 삭제되므로 `docker images`에서는 `hello-world`가 보이고 `docker ps -a`에는 해당 컨테이너가 보이지 않았다.

### 7-3. 이미지 다운로드와 목록 확인

```bash
docker pull nginx:alpine
docker images
```

```text
IMAGE                ID             CONTENT SIZE
hello-world:latest   c3cbe1cc1aa5   9.49kB
nginx:alpine         4a73073bd557   27MB
```

- 이미지: 프로그램 실행에 필요한 파일과 설정을 담은 읽기 전용 설계도
- 컨테이너: 이미지로 생성해 실제 프로세스가 동작하는 실행 인스턴스
- `nginx:alpine`: `nginx` 이미지의 Alpine Linux 기반 태그

### 7-4. NGINX 컨테이너 운영

백그라운드 컨테이너를 생성했다.

```bash
docker run -d --name basic-nginx nginx:alpine
```

`-d`는 백그라운드 실행, `--name basic-nginx`는 컨테이너 이름 지정 옵션이다.

자원 사용량을 한 번만 확인했다.

```bash
docker stats --no-stream
```

```text
NAME          CPU %   MEM USAGE / LIMIT       MEM %   PIDS
basic-nginx   0.00%   5.914MiB / 15.69GiB    0.04%   7
```

컨테이너를 정상 종료하고 상태를 확인했다.

```bash
docker stop basic-nginx
docker ps -a
```

```text
IMAGE          STATUS        NAMES
nginx:alpine   Exited (0)    basic-nginx
```

`Exited (0)`은 컨테이너의 주 프로세스가 오류 없이 정상 종료됐다는 의미다. 마지막으로 정지된 컨테이너를 삭제했다.

```bash
docker rm basic-nginx
```

### 7-5. Ubuntu 일회성 컨테이너

Ubuntu 컨테이너 안에서 현재 위치, 루트 디렉토리 목록, 문자열 출력을 실행했다.

```bash
docker run --name ubuntu-once ubuntu:24.04 \
  bash -lc 'pwd; ls -la; echo "hello from ubuntu"'
```

핵심 결과:

```text
/
.dockerenv
bin -> usr/bin
etc
home
usr
var
hello from ubuntu
```

명령 실행이 끝나자 컨테이너의 주 프로세스인 `bash`도 종료됐다.

```bash
docker ps -a
docker logs ubuntu-once
```

```text
IMAGE          STATUS       NAMES
ubuntu:24.04   Exited (0)   ubuntu-once
```

`docker logs`에서 최초 실행 때 출력한 `/`, 파일 목록, `hello from ubuntu`를 다시 확인했다.

### 7-6. 실행 중인 Ubuntu 컨테이너와 `exec`

`sleep infinity`를 주 프로세스로 사용해 종료되지 않는 컨테이너를 백그라운드로 실행했다.

```bash
docker run -d --name ubuntu-running ubuntu:24.04 sleep infinity
```

실행 중인 컨테이너에서 추가 명령을 실행했다.

```bash
docker exec ubuntu-running \
  bash -lc 'pwd; echo "exec keeps PID 1 running"'
```

```text
/
exec keeps PID 1 running
```

```bash
docker ps
```

```text
IMAGE          COMMAND            STATUS   NAMES
ubuntu:24.04   "sleep infinity"   Up       ubuntu-running
```

`docker exec`으로 실행한 Bash가 끝나도 주 프로세스인 `sleep infinity`가 계속 실행되므로 컨테이너는 `Up` 상태를 유지했다. 실습이 끝난 뒤 두 Ubuntu 컨테이너를 삭제했다.

```bash
docker rm -f ubuntu-running ubuntu-once
```

### 7-7. `run`, `start`, `exec` 차이

| 명령 | 동작 |
|---|---|
| `docker run IMAGE` | 이미지로 새 컨테이너를 생성하고 실행 |
| `docker start CONTAINER` | 정지된 기존 컨테이너를 다시 실행 |
| `docker exec CONTAINER CMD` | 실행 중인 컨테이너에서 추가 명령 실행 |

### 7-8. 트러블슈팅 — `docker -ps -a`

- 문제: `unknown shorthand flag: 'p' in -ps`
- 원인: `ps`는 옵션이 아니라 Docker의 하위 명령인데 앞에 `-`를 붙였다.
- 해결: Docker 명령 구조에 맞게 `docker ps -a`로 수정했다.

```bash
# 잘못된 명령
docker -ps -a

# 수정한 명령
docker ps -a
```

### 7-9. 트러블슈팅 — hello-world 재시작 실패

- 문제: `docker start hello-world`가 `No such container` 오류를 반환했다.
- 원인: `hello-world`는 이미지 이름이며, `docker run --rm`으로 실행한 컨테이너는 종료 직후 자동 삭제됐다.
- 해결: 새 컨테이너가 필요하면 `docker run --rm hello-world`를 다시 실행한다. 재시작할 컨테이너를 남기려면 `--rm` 없이 이름을 지정해야 한다.

```bash
docker run --name hello-test hello-world
docker start -a hello-test
```

### 7-10. 트러블슈팅 — `--no-steam` 오타

- 문제: `docker stats --no-steam`이 `unknown flag` 오류를 반환했다.
- 원인: 올바른 옵션 이름은 `--no-stream`이다.
- 해결: 도움말과 계획서의 명령을 확인하고 정확한 옵션으로 수정했다.

```bash
docker stats --no-stream
```

전체 운영 로그: [docs/logs/05-docker-basic.txt](docs/logs/05-docker-basic.txt)

## 8. 커스텀 Docker 이미지와 포트 매핑

`nginx:alpine`을 베이스로 사용하고 `site/`를 NGINX 정적 파일 경로에 복사했다. `HEALTHCHECK`로 HTTP 응답 상태도 점검한다.

```bash
docker build -t developer-workspace-web:1.0 .
docker run -d --name workspace-web -p 8080:80 developer-workspace-web:1.0
docker run -d --name workspace-web-8081 -p 8081:80 developer-workspace-web:1.0
curl -i http://localhost:8080
curl http://localhost:8081
```

확인 결과:

```text
HTTP/1.1 200 OK
Server: nginx/1.31.3
workspace-web       Up (healthy)   0.0.0.0:8080->80/tcp
workspace-web-8081  Up (healthy)   0.0.0.0:8081->80/tcp
```

같은 이미지로 만든 두 컨테이너가 서로 다른 호스트 포트에서 같은 페이지를 제공했다.

![localhost 8080 포트 매핑 접속 성공](docs/images/port-mapping.png)

상세 로그: [커스텀 이미지 빌드 및 실행](docs/logs/06-image-build.txt)

### 8-1. 트러블슈팅 — 빈 Dockerfile

첫 빌드에서 `the Dockerfile cannot be empty`가 발생했다. Dockerfile이 빈 상태여서 빌드 지시가 하나도 없는 것이 원인이었다. `FROM`, `LABEL`, `COPY`, `EXPOSE`, `HEALTHCHECK`를 작성한 후 같은 태그로 재빌드해 해결했다.

## 9. 바인드 마운트 변경 반영

```bash
docker run -d --name workspace-bind -p 8082:80 \
  --mount type=bind,source="${PWD}/site",target=/usr/share/nginx/html,readonly \
  nginx:alpine
curl http://localhost:8082
```

`site/index.html`에 버전 2 문구를 추가한 후, 컨테이너를 재시작하지 않고 같은 URL을 다시 조회했다.

```text
페이지 버전: 2 — bind mount 변경 반영 완료
```

호스트 파일이 실행 중인 컨테이너에 즉시 노출되는 것을 확인했다. 마운트는 `readonly`이므로 컨테이너 내부에서는 호스트 소스를 변경할 수 없다.

![bind mount 변경 반영 후 페이지](docs/images/bind-after.png)

상세 로그: [바인드 마운트 변경 전후](docs/logs/07-bind-mount.txt)

## 10. Docker 볼륨 데이터 영속성

```bash
docker volume create workspace-data
docker run -d --name volume-writer \
  --mount source=workspace-data,target=/data \
  ubuntu:24.04 sleep infinity
docker exec volume-writer \
  bash -lc 'echo "persistent-data" > /data/proof.txt'
docker rm -f volume-writer
docker run --rm --mount source=workspace-data,target=/data \
  ubuntu:24.04 cat /data/proof.txt
```

결과:

```text
persistent-data
```

첫 컨테이너를 삭제한 뒤에도 named volume은 Docker가 별도로 관리하므로, 새 컨테이너에서 같은 데이터를 읽을 수 있었다.

상세 로그: [Docker 볼륨 영속성](docs/logs/08-volume.txt)

## 11. 재현 방법

```bash
git clone https://github.com/djfksjd/codyssey_1-1.git
cd codyssey_1-1
docker build -t developer-workspace-web:1.0 .
docker run -d --name workspace-web -p 8080:80 developer-workspace-web:1.0
curl -i http://localhost:8080
```

브라우저에서 <http://localhost:8080>을 열면 `Developer Workspace` 페이지가 표시된다. 실습 후에는 다음과 같이 정리한다.

```bash
docker rm -f workspace-web workspace-web-8081 workspace-bind
```

## 12. 상세 로그

- [실행 환경 확인 로그](docs/logs/01-environment.txt)
- [터미널 기본 조작 로그](docs/logs/02-terminal.txt)
- [파일과 디렉토리 권한 로그](docs/logs/03-permissions.txt)
- [OrbStack 및 Docker 엔진 점검 로그](docs/logs/04-docker-check.txt)
- [Docker 이미지와 컨테이너 운영 로그](docs/logs/05-docker-basic.txt)
- [커스텀 이미지 빌드 및 포트 매핑 로그](docs/logs/06-image-build.txt)
- [바인드 마운트 변경 반영 로그](docs/logs/07-bind-mount.txt)
- [Docker 볼륨 영속성 로그](docs/logs/08-volume.txt)
- [Git/GitHub 설정 및 Ruleset 로그](docs/logs/09-git.txt)
