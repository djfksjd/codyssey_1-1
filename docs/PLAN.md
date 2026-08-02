# 내 컴퓨터에 개발자용 작업실 꾸미기 — 진행 계획

## 0. 과제 진행 원칙

- 모든 실습은 터미널에서 직접 수행한다.
- 명령을 실행할 때마다 **명령어와 핵심 출력**을 기록한다.
- 스크린샷만 남기지 말고 README에도 텍스트 로그를 함께 작성한다.
- 스크린샷은 `docs/images/`에 저장하고 README에서 링크한다.
- 토큰, 비밀번호, 인증 코드, 개인키는 절대 기록하거나 캡처하지 않는다.
- 실제로 확인하지 않은 항목은 완료 표시하지 않는다.
- 개인 PC의 절대 경로 대신 `${PWD}`, 상대 경로, `<사용자명>` 같은 표현을 사용한다.
- 서울캠퍼스에서는 Docker Desktop 대신 **OrbStack**을 실행한 뒤 동일한 `docker` 명령을 사용한다.

## 1. 최종 목표

아래 결과물을 GitHub 저장소 하나에서 모두 확인할 수 있게 만든다.

- [x] 프로젝트 설명과 전체 실습 결과가 담긴 `README.md`
- [x] 직접 작성한 `Dockerfile`
- [x] 커스텀 웹 페이지 소스
- [x] 포트 매핑 접속 증거
- [x] 바인드 마운트 변경 반영 증거
- [x] Docker 볼륨 데이터 영속성 증거
- [x] 터미널 및 파일 권한 실습 로그
- [x] Docker 설치·운영·검증 로그
- [x] Git 설정 및 공개 GitHub 저장소 연동
- [x] `main` 브랜치 Ruleset 적용
- [x] VSCode 연동 화면 증거
- [x] 문제 해결 과정 2건 이상
- [x] 재현 방법과 결과 확인 링크

## 2. 프로젝트 폴더 구조와 파일별 작성 방법

```text
.
├── README.md
├── Dockerfile
├── .dockerignore
├── .gitignore
├── site/
│   ├── index.html
│   └── style.css
├── practice/
│   ├── permissions/
│   └── terminal/
├── docs/
│   ├── PLAN.md
│   ├── 도커명령어.md
│   ├── logs/
│   │   ├── 01-environment.txt
│   │   ├── 02-terminal.txt
│   │   ├── 03-permissions.txt
│   │   ├── 04-docker-check.txt
│   │   ├── 05-docker-basic.txt
│   │   ├── 06-image-build.txt
│   │   ├── 07-bind-mount.txt
│   │   ├── 08-volume.txt
│   │   └── 09-git.txt
│   └── images/
│       ├── port-mapping.png
│       ├── bind-before.png
│       ├── bind-after.png
│       └── github-vscode.png
└── compose.yaml                 # 보너스 과제를 할 경우
```

`PLAN.md`와 Docker 참고 문서는 실행 파일이 아니라 프로젝트 문서이므로 `docs/`에 배치한다.  
과제의 시작점은 항상 루트의 `README.md`이며, 평가자는 README에서 계획서, 상세 로그, 증거 이미지로 이동할 수 있어야 한다.

### 2-1. 루트 디렉토리

저장소 루트에는 프로젝트를 실행하거나 평가할 때 가장 먼저 찾는 파일을 둔다.

#### `README.md`

**역할**

- 최종 제출용 기술 문서이자 저장소의 시작 페이지다.
- 평가자가 다른 파일을 직접 찾아다니지 않아도 전체 수행 내용을 확인할 수 있어야 한다.

**넣어야 할 내용**

1. 프로젝트 목표
2. 실행 환경
3. 완료 체크리스트
4. 터미널과 권한 실습 결과
5. Docker 설치 및 운영 결과
6. Dockerfile의 커스텀 포인트
7. 포트 매핑, 바인드 마운트, 볼륨 검증
8. Git/GitHub/VSCode 연동
9. 트러블슈팅 2건 이상
10. 재현 방법
11. 상세 로그와 이미지 링크

**넣는 방식**

핵심 명령과 중요한 결과는 README에 직접 코드 블록으로 작성한다. 출력이 너무 길면 핵심 부분만 README에 넣고 전체 출력은 `docs/logs/` 파일로 연결한다.

````markdown
### Docker 버전 확인

실행 명령:

```bash
docker --version
```

결과:

```text
Docker version <실제로 확인한 버전>
```

[전체 환경 확인 로그](docs/logs/01-environment.txt)
````

이미지는 상대 경로로 연결한다.

```markdown
![8080 포트 접속 성공](docs/images/port-mapping.png)
```

#### `Dockerfile`

**역할**

- `nginx:alpine`을 기반으로 커스텀 웹 이미지를 만드는 빌드 설명서다.

**넣어야 할 내용**

- 베이스 이미지
- 이미지 정보 라벨
- `site/`의 정적 파일을 NGINX 서비스 경로로 복사하는 명령
- 필요하다면 상태 점검용 `HEALTHCHECK`

**작성 방식 예시**

```dockerfile
FROM nginx:alpine

LABEL org.opencontainers.image.title="developer-workspace-web"
LABEL org.opencontainers.image.description="Docker workstation mission web server"

COPY site/ /usr/share/nginx/html/

EXPOSE 80
```

버전 재현성을 더 높이려면 최종 제출 전에 실제 사용 가능한 고정 태그를 확인하여 사용한다. 비밀번호나 토큰을 `ENV`, `ARG`, `COPY`로 이미지에 넣지 않는다.

#### `.dockerignore`

**역할**

- Docker 빌드에 필요 없는 파일이 빌드 컨텍스트와 이미지에 포함되지 않도록 한다.
- 빌드 속도를 높이고 Git 정보나 증거 파일의 불필요한 복사를 막는다.

**넣는 방식 예시**

```text
.git
.gitignore
docs
practice
README.md
compose.yaml
```

`Dockerfile`과 `site/`는 빌드에 필요하므로 제외 목록에 넣지 않는다.

#### `.gitignore`

**역할**

- 운영체제와 에디터가 만드는 임시 파일, 개인 설정, 비밀 값이 Git에 올라가는 것을 막는다.

**넣는 방식 예시**

```gitignore
.DS_Store
.vscode/
.env
*.pem
*.key
```

`.env` 파일이 필요해지면 실제 값은 제외하고 `.env.example`만 커밋한다. 과제 증거인 `docs/logs/*.txt`와 `docs/images/*.png`는 제출해야 하므로 무시하지 않는다.

#### `compose.yaml` — 보너스

**역할**

- 긴 `docker run` 명령을 파일에 선언하여 같은 설정으로 반복 실행할 수 있게 한다.

**넣어야 할 내용**

- 서비스 이름
- 빌드 위치 또는 이미지
- 포트 매핑
- 필요한 바인드 마운트, 볼륨, 환경 변수

**운영 방식**

```bash
docker compose up -d
docker compose ps
docker compose logs
docker compose down
```

필수 과제를 먼저 완료한 뒤 생성한다. 아직 보너스를 수행하지 않는다면 빈 파일을 만들 필요가 없다.

### 2-2. `site/` — 웹 서버 소스

Docker 이미지에 포함할 정적 웹 페이지를 넣는다.

#### `site/index.html`

**넣어야 할 내용**

- 과제명
- 커스텀 이미지가 정상 실행되었음을 알 수 있는 고유 문구
- 포트 매핑, 바인드 마운트 실습에서 변경 여부를 알아볼 수 있는 버전 문구
- `style.css` 연결

**작성 방식 예시**

```html
<!doctype html>
<html lang="ko">
  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Developer Workspace</title>
    <link rel="stylesheet" href="style.css">
  </head>
  <body>
    <main>
      <h1>내 컴퓨터에 개발자용 작업실 꾸미기</h1>
      <p>Custom NGINX image is running.</p>
      <p>페이지 버전: 1</p>
    </main>
  </body>
</html>
```

바인드 마운트 검증 때 `페이지 버전: 1`을 `페이지 버전: 2 — bind mount 적용`처럼 변경하면 전후 차이가 분명해진다.

#### `site/style.css`

**넣어야 할 내용**

- 배경색, 글자색, 콘텐츠 배치처럼 페이지가 기본 NGINX 화면과 다르다는 것을 보여주는 스타일
- 과도한 외부 라이브러리 없이 로컬 파일만으로 표시되는 스타일

브라우저 캡처에서 글자와 상태 문구가 잘 보이도록 대비가 높은 색을 사용한다.

### 2-3. `practice/` — 터미널과 권한 실습 공간

제출용 프로그램 파일이 아니라 CLI 명령을 안전하게 연습하는 공간이다.

#### `practice/terminal/`

다음 작업에 사용할 임시 파일과 디렉토리를 만든다.

- `mkdir`로 디렉토리 생성
- `touch`로 빈 파일 생성
- `printf`와 `cat`으로 내용 작성·확인
- `cp`로 복사
- `mv`로 이동 또는 이름 변경
- `rm`, `rmdir`로 삭제

실습 중 삭제하는 파일은 최종 저장소에 남지 않아도 된다. 중요한 것은 명령과 출력이 `docs/logs/02-terminal.txt` 및 README에 기록되는 것이다.

#### `practice/permissions/`

권한 변경용 파일과 디렉토리를 만든다.

```text
practice/permissions/
├── sample.txt
└── sample-dir/
```

`chmod` 전후의 `ls -l` 출력을 `docs/logs/03-permissions.txt`에 기록한다. 권한 실습을 완료한 파일은 전후 상태 설명을 위해 유지해도 되고, 로그가 충분하다면 정리해도 된다.

### 2-4. `docs/` — 계획, 참고 자료, 상세 증거

#### `docs/PLAN.md`

- 현재 문서다.
- 전체 일정, 실행 순서, 완료 조건을 관리한다.
- 실습을 끝낼 때 체크박스를 갱신하되, 실제 증거가 있을 때만 `[x]`로 바꾼다.
- README에서 `[진행 계획](docs/PLAN.md)` 형식으로 연결한다.

#### `docs/도커명령어.md`

- OrbStack과 Docker 명령을 찾아보기 위한 학습 참고 자료다.
- 실제 과제 수행 결과는 이 파일이 아니라 README와 `docs/logs/`에 기록한다.
- README에서 `[Docker 명령어 참고](docs/도커명령어.md)`로 연결할 수 있다.

#### `docs/logs/`

터미널에서 실행한 **명령과 실제 출력**을 주제별 일반 텍스트 파일로 저장한다. 예시 출력이나 예상 결과를 실제 결과처럼 넣으면 안 된다.

| 파일 | 기록할 내용 | 대표 명령 |
|---|---|---|
| `01-environment.txt` | OS, 쉘, OrbStack, Docker, Git 버전 | `sw_vers`, `echo "$SHELL"`, `orb version`, `docker --version`, `git --version` |
| `02-terminal.txt` | 위치, 목록, 생성, 복사, 이동, 삭제, 내용 확인 | `pwd`, `ls -la`, `mkdir`, `touch`, `cat`, `cp`, `mv`, `rm` |
| `03-permissions.txt` | 파일과 디렉토리 권한 변경 전후 | `ls -l`, `ls -ld`, `chmod` |
| `04-docker-check.txt` | Docker 엔진과 컨텍스트 점검 | `orb status`, `docker context ls`, `docker info`, `docker run --rm hello-world` |
| `05-docker-basic.txt` | 이미지와 컨테이너 기본 운영 | `docker images`, `docker ps -a`, `docker logs`, `docker stats --no-stream` |
| `06-image-build.txt` | 커스텀 이미지 빌드, 실행, 접속 | `docker build`, `docker run`, `docker ps`, `curl` |
| `07-bind-mount.txt` | 호스트 파일 변경 전후 응답 | 바인드 마운트 `docker run`, 변경 전후 `curl` |
| `08-volume.txt` | 볼륨 생성, 데이터 작성, 컨테이너 삭제 후 재확인 | `docker volume create`, `docker exec`, `docker rm`, `docker run` |
| `09-git.txt` | 공개해도 안전한 Git 설정과 원격 연결 상태 | `git config --get`, `git status`, `git remote -v` |

**권장 기록 방식 1 — 짧은 출력**

명령을 직접 실행한 뒤 명령과 출력을 텍스트 파일에 복사하여 붙여 넣는다. 명령 앞에 `$`를 표시하면 입력과 출력이 구분된다.

```text
$ docker --version
Docker version <실제 출력>
```

**권장 기록 방식 2 — 긴 출력**

`tee`를 사용하면 화면으로 확인하면서 파일에도 저장할 수 있다.

```bash
docker info 2>&1 | tee docs/logs/04-docker-check.txt
```

같은 파일에 여러 명령을 추가할 때는 `tee -a`를 사용한다.

```bash
docker run --rm hello-world 2>&1 | tee -a docs/logs/04-docker-check.txt
```

단, 파이프만 사용하면 입력한 명령 자체가 로그에 자동으로 남지 않을 수 있다. 제출 전에 파일을 열어 **명령과 출력이 모두 있는지** 확인한다.

민감정보가 섞일 수 있는 전체 환경 변수, 인증 설정, `git config --list --show-origin` 전체 출력은 그대로 저장하지 않는다. 필요한 항목만 `git config --get`으로 선별한다.

#### `docs/images/`

텍스트만으로 증명하기 어려운 브라우저 접속과 GUI 연동 화면을 저장한다.

| 파일 | 캡처해야 할 화면 |
|---|---|
| `port-mapping.png` | 주소창의 `http://localhost:8080`과 커스텀 웹 페이지가 동시에 보이는 화면 |
| `bind-before.png` | 바인드 마운트 파일 변경 전 페이지와 주소창 |
| `bind-after.png` | 변경된 문구가 표시된 페이지와 동일 포트 주소창 |
| `github-vscode.png` | VSCode에서 현재 저장소의 Source Control 또는 GitHub 연동을 확인할 수 있는 화면 |

**이미지를 넣는 순서**

1. 검증할 컨테이너와 페이지를 실행한다.
2. 주소창, 포트, 결과 문구가 한 화면에 보이게 한다.
3. 토큰, 이메일, 알림, 다른 탭 등 개인정보가 보이지 않는지 확인한다.
4. macOS 캡처 도구로 필요한 영역을 촬영한다.
5. 위 표의 파일명으로 `docs/images/`에 저장한다.
6. 이미지를 직접 열어 글자가 읽히는지 확인한다.
7. README에서 상대 경로로 첨부한다.

```markdown
![포트 매핑 접속 결과](docs/images/port-mapping.png)
```

이미지 파일만 넣지 말고, 이미지 바로 위나 아래에 실행 명령과 무엇을 증명하는지 설명한다.

### 2-5. 빈 디렉토리와 Git 사용 시 주의

Git은 빈 디렉토리 자체를 추적하지 않는다. `docs/logs/`, `docs/images/`, `practice/`가 비어 있으면 GitHub에는 보이지 않는다.

- 실습을 곧 진행한다면 실제 로그, 이미지, 실습 파일이 생긴 뒤 커밋한다.
- 빈 구조도 먼저 GitHub에 보여야 한다면 해당 디렉토리에 `.gitkeep`을 넣을 수 있다.
- 실제 파일이 들어온 뒤 `.gitkeep`은 삭제해도 된다.
- `.png` 증거 파일은 실제 캡처 전에 빈 파일이나 가짜 이미지로 만들지 않는다.

### 2-6. README에서 파일을 연결하는 예시

````markdown
## 문서 및 증거

- [전체 진행 계획](docs/PLAN.md)
- [Docker 명령어 참고](docs/도커명령어.md)
- [실행 환경 전체 로그](docs/logs/01-environment.txt)
- [Docker 이미지 빌드 로그](docs/logs/06-image-build.txt)

## 포트 매핑 검증

실행 명령:

```bash
docker run -d --name workspace-web -p 8080:80 developer-workspace-web:1.0
```

접속 결과:

![localhost 8080 접속 성공](docs/images/port-mapping.png)
````

README에는 핵심 결과를 요약하고, 상세 원본은 `docs/`에 보관하는 방식으로 중복을 줄인다.

## 3. 40시간 학습 일정

| 단계 | 내용 | 예상 시간 | 결과물 |
|---|---|---:|---|
| 1 | 저장소·폴더 구조 준비 및 환경 조사 | 3시간 | 초기 저장소, 환경 정보 |
| 2 | 터미널 기본 조작과 경로 학습 | 4시간 | 터미널 명령 로그 |
| 3 | 파일·디렉토리 권한 실습 | 3시간 | 권한 변경 전/후 로그 |
| 4 | OrbStack/Docker 점검과 기본 운영 | 6시간 | Docker 운영 로그 |
| 5 | Dockerfile과 커스텀 웹 서버 제작 | 7시간 | Dockerfile, 웹 소스 |
| 6 | 포트 매핑 및 접속 검증 | 3시간 | curl/브라우저 증거 |
| 7 | 바인드 마운트와 볼륨 영속성 검증 | 5시간 | 변경 반영·영속성 로그 |
| 8 | Git/GitHub/VSCode 연동 | 3시간 | Git 로그, 연동 증거 |
| 9 | 트러블슈팅 및 README 완성 | 4시간 | 최종 기술 문서 |
| 10 | 재현 테스트와 제출 전 보안 검사 | 2시간 | 최종 검수 결과 |
| **합계** |  | **40시간** |  |

## 4. 학습 개념 및 용어 정리

실습 중 처음 접한 용어와 명령을 빠르게 다시 찾아볼 수 있도록 정리한다. 명령어 설명과 실제 실행 코드를 분리하여, 코드 블록은 그대로 복사해 실행할 수 있게 유지한다.

### 4-1. 개발 환경 기본 용어

| 용어 | 쉬운 설명 | 이 과제에서의 역할 |
|---|---|---|
| 운영체제(OS) | 컴퓨터의 하드웨어와 프로그램을 관리하는 기본 소프트웨어 | 현재 실습 환경이 macOS인지 확인 |
| 커널(Kernel) | 운영체제의 핵심으로 CPU, 메모리, 장치를 직접 관리하는 부분 | `uname -a`로 Darwin 커널 정보 확인 |
| 아키텍처(Architecture) | CPU가 명령을 처리하는 구조 | 현재 환경의 `x86_64` 여부 확인 |
| 터미널(Terminal) | 셸과 문자로 명령을 주고받는 화면 또는 프로그램 | 모든 과제 명령을 입력하고 출력을 확인 |
| 셸(Shell) | 사용자가 입력한 명령을 해석하여 운영체제에 전달하는 프로그램 | 현재 환경에서는 `/bin/zsh` 사용 |
| CLI | Command Line Interface의 약자로, 문자 명령으로 프로그램을 조작하는 방식 | Docker와 Git을 명령어로 관리 |
| GUI | Graphical User Interface의 약자로, 버튼과 창으로 프로그램을 조작하는 방식 | VSCode와 브라우저 화면 증거 확인 |
| 호스트(Host) | Docker 컨테이너를 실행하는 실제 내 컴퓨터 | 포트 매핑과 바인드 마운트의 기준 |

터미널은 명령을 입력하는 **공간**, 셸은 그 명령을 이해하고 처리하는 **명령 해석기**라고 구분할 수 있다.

### 4-2. 실행 환경 확인 명령

| 명령 | 무엇을 확인하는가 | 쉽게 말하면 |
|---|---|---|
| `pwd` | 현재 작업 디렉토리의 절대 경로 | “지금 어느 폴더에 있는가?” |
| `uname -a` | 커널, 호스트, 아키텍처 등 시스템 정보 | “현재 시스템의 핵심 정보는 무엇인가?” |
| `sw_vers` | macOS 제품명, 버전, 빌드 번호 | “설치된 macOS 버전은 무엇인가?” |
| `echo "$SHELL"` | 현재 사용자의 기본 로그인 셸 | “어떤 명령 해석기를 사용하는가?” |
| `orb version` | OrbStack 버전 | “설치된 OrbStack 버전은 무엇인가?” |
| `docker --version` | Docker CLI 버전 | “Docker 명령 도구의 버전은 무엇인가?” |
| `docker compose version` | Docker Compose 버전 | “Compose 관리 도구의 버전은 무엇인가?” |
| `git --version` | Git 버전 | “설치된 Git 버전은 무엇인가?” |

`docker --version`은 Docker 명령 도구가 설치됐다는 사실을 보여준다. Docker 엔진이 실제로 동작하는지는 `docker info`나 `docker run --rm hello-world`로 별도 확인해야 한다.

### 4-3. 터미널 경로 용어

| 용어 | 의미 | 예시 |
|---|---|---|
| 디렉토리 | 파일과 다른 디렉토리를 담는 공간. 일반적으로 폴더라고도 부른다. | `practice/terminal` |
| 루트 디렉토리 | 파일 시스템의 가장 위에 있는 시작 지점 | `/` |
| 홈 디렉토리 | 현재 사용자에게 할당된 기본 디렉토리 | `$HOME` |
| 작업 디렉토리 | 현재 명령을 실행하고 있는 위치 | `pwd`로 확인 |
| 절대 경로 | 루트부터 대상까지 전부 적은 경로 | `/Users/<사용자>/project` |
| 상대 경로 | 현재 작업 디렉토리를 기준으로 적은 경로 | `source/hello.txt` |
| `.` | 현재 디렉토리 | `docker build .` |
| `..` | 상위 디렉토리 | `cd ..` |

절대 경로는 위치가 분명하지만 개인 컴퓨터 경로에 종속될 수 있다. 상대 경로는 저장소 위치가 달라져도 같은 구조에서 재사용하기 쉬워 재현성에 유리하다.

### 4-4. 터미널 명령과 옵션

| 명령 또는 옵션 | 의미 | 사용 예 |
|---|---|---|
| `ls` | 디렉토리의 항목 목록 확인 | `ls` |
| `-l` | 권한, 소유자, 크기, 수정 시각을 포함한 상세 형식 | `ls -l` |
| `-a` | 이름이 `.`으로 시작하는 숨김 항목까지 모두 표시 | `ls -a` |
| `-d` | 디렉토리 내부가 아니라 디렉토리 자체 정보를 표시 | `ls -ld sample-dir` |
| `cd` | 작업 디렉토리 이동 | `cd practice/terminal` |
| `mkdir` | 디렉토리 생성 | `mkdir source` |
| `mkdir -p` | 필요한 상위 디렉토리까지 함께 생성하고, 이미 존재해도 오류를 내지 않음 | `mkdir -p practice/terminal/source` |
| `touch` | 파일이 없으면 빈 파일을 생성하고, 있으면 수정 시각 갱신 | `touch hello.txt` |
| `cat` | 파일 내용을 표준 출력으로 표시 | `cat hello.txt` |
| `cp` | 파일이나 디렉토리 복사 | `cp hello.txt backup.txt` |
| `cp -i` | 덮어쓰기 전에 사용자에게 확인 | `cp -i hello.txt backup.txt` |
| `mv` | 파일 또는 디렉토리 이동, 같은 위치에서는 이름 변경 | `mv old.txt new.txt` |
| `rm` | 파일 삭제 | `rm sample.txt` |
| `rmdir` | 비어 있는 디렉토리 삭제 | `rmdir empty-directory` |

`ls -la`처럼 짧은 옵션은 합쳐 쓸 수 있다. 이 명령은 `ls -l -a`와 같은 의미다.

### 4-5. 리다이렉션과 표준 출력

명령이 터미널 화면으로 내보내는 결과를 **표준 출력(stdout)**이라고 한다. 리다이렉션을 사용하면 이 출력을 화면 대신 파일로 보낼 수 있다.

| 기호 | 의미 | 주의사항 |
|---|---|---|
| `>` | 출력을 파일에 덮어쓰기 | 기존 내용이 있으면 지워지고 새 내용으로 바뀜 |
| `>>` | 출력을 파일 끝에 추가 | 기존 내용을 유지하고 새 내용을 이어 붙임 |
| `2>` | 오류 출력을 파일로 보내기 | 일반 출력과 오류 출력을 구분할 때 사용 |
| `2>&1` | 오류 출력을 일반 출력과 같은 곳으로 보내기 | 명령 결과와 오류를 하나의 로그에 저장할 때 사용 |
| `\|` | 앞 명령의 출력을 다음 명령의 입력으로 전달 | `docker info 2>&1 \| tee log.txt` |

예시:

```bash
# 파일을 새 내용으로 덮어쓴다.
printf 'developer workspace\n' > source/hello.txt

# 기존 내용 뒤에 한 줄을 추가한다.
printf 'second line\n' >> source/hello.txt

# 화면으로 확인하면서 파일에도 저장한다.
docker info 2>&1 | tee docs/logs/04-docker-check.txt
```

### 4-6. 파일 권한 용어

권한 문자열은 다음 순서로 읽는다.

```text
-rwxr-xr-x
│├─┬┘├─┬┘├─┬┘
│ │   │   └── 기타 사용자 권한
│ │   └────── 그룹 권한
│ └────────── 소유자 권한
└──────────── 파일 종류(-: 파일, d: 디렉토리)
```

| 권한 | 숫자 | 파일 | 디렉토리 |
|---|---:|---|---|
| `r` | 4 | 내용 읽기 | 내부 항목 이름 확인 |
| `w` | 2 | 내용 수정 | 내부 항목 생성·삭제 |
| `x` | 1 | 프로그램으로 실행 | 디렉토리 진입 및 내부 경로 접근 |

숫자 권한은 각 사용자 범주의 권한 값을 더해서 계산한다.

- `7 = 4 + 2 + 1` → `rwx`
- `6 = 4 + 2` → `rw-`
- `5 = 4 + 1` → `r-x`
- `0` → `---`

따라서 `755`는 `rwxr-xr-x`, `644`는 `rw-r--r--`, `700`은 `rwx------`를 의미한다.

### 4-7. Docker 기본 용어

| 용어 | 의미 | 비유 |
|---|---|---|
| Docker Engine | 이미지와 컨테이너를 실제로 생성·실행하는 백그라운드 엔진 | 작업을 수행하는 엔진 |
| Docker CLI | `docker` 명령을 입력해 엔진에 요청하는 도구 | 엔진에 보내는 조종 장치 |
| OrbStack | macOS에서 Docker Engine을 실행할 수 있게 제공하는 환경 | Docker가 작동하는 작업 공간 |
| 이미지(Image) | 실행에 필요한 파일과 설정을 담은 읽기 전용 템플릿 | 컨테이너를 만드는 설계도 |
| 컨테이너(Container) | 이미지로 생성한 격리된 실행 인스턴스 | 설계도로 실제 만든 실행 공간 |
| Dockerfile | 커스텀 이미지를 만드는 과정을 작성한 파일 | 이미지 제작 설명서 |
| 레지스트리(Registry) | 이미지를 저장하고 내려받는 원격 저장소 | 이미지 창고 |
| Docker Hub | 대표적인 공개 Docker 이미지 레지스트리 | 공개 이미지 창고 |
| 컨텍스트(Context) | Docker CLI가 명령을 보낼 엔진 연결 대상 | 조종할 Docker 엔진 선택 |
| 포트 매핑 | 호스트 포트와 컨테이너 포트를 연결하는 설정 | 외부에서 컨테이너 서비스로 들어가는 통로 |
| 바인드 마운트 | 호스트의 실제 경로를 컨테이너 경로에 직접 연결 | 내 폴더를 컨테이너와 공유 |
| Docker 볼륨 | Docker가 관리하며 컨테이너와 분리해 보존하는 데이터 저장소 | 컨테이너를 지워도 남는 저장 공간 |

### 4-8. Git과 GitHub 기본 용어

| 용어 | 의미 |
|---|---|
| 저장소(Repository) | 프로젝트 파일과 Git 변경 이력이 저장되는 공간 |
| 작업 디렉토리 | 실제 파일을 수정하는 현재 프로젝트 폴더 |
| 스테이징 영역 | 다음 커밋에 포함할 변경을 임시로 선택하는 영역 |
| 커밋(Commit) | 선택한 변경과 메시지를 하나의 이력으로 기록한 단위 |
| 브랜치(Branch) | 기존 이력에서 독립적으로 작업하기 위한 변경 흐름 |
| `main` | 이 프로젝트의 기본 브랜치 |
| 원격 저장소(Remote) | GitHub처럼 네트워크를 통해 연결하는 외부 Git 저장소 |
| `origin` | 기본 원격 저장소에 관례적으로 붙이는 이름 |
| `origin/main` | 원격 저장소에 있는 `main` 브랜치를 가리키는 이름 |
| Push | 로컬 커밋을 원격 저장소로 전송하는 작업 |
| Pull Request(PR) | 작업 브랜치의 변경을 기본 브랜치에 병합하도록 제안·검토하는 기능 |
| Ruleset | 브랜치 삭제, 강제 푸시, PR 요구 등을 제어하는 GitHub 보호 규칙 모음 |

### 4-9. Docker 명령과 옵션

Docker 명령은 일반적으로 `docker 명령 [옵션] 대상` 순서로 작성한다.

| 명령 또는 옵션 | 의미 |
|---|---|
| `docker pull IMAGE` | 레지스트리에서 이미지를 다운로드 |
| `docker images` | 로컬에 저장된 이미지 목록 확인 |
| `docker run IMAGE` | 이미지로 새 컨테이너를 생성하고 실행 |
| `docker start CONTAINER` | 정지된 기존 컨테이너를 다시 실행 |
| `docker exec CONTAINER CMD` | 실행 중인 컨테이너 안에서 추가 명령 실행 |
| `docker ps` | 실행 중인 컨테이너 목록 확인 |
| `docker ps -a` | 정지·종료된 항목을 포함한 모든 컨테이너 확인 |
| `docker logs CONTAINER` | 컨테이너의 표준 출력과 오류 로그 확인 |
| `docker stats` | 컨테이너의 CPU·메모리 등 자원 사용량을 계속 확인 |
| `docker stop CONTAINER` | 실행 중인 컨테이너를 정상 종료 |
| `docker rm CONTAINER` | 정지된 컨테이너 삭제 |
| `docker rmi IMAGE` | 로컬 이미지 삭제 |
| `-d`, `--detach` | 컨테이너를 백그라운드에서 실행 |
| `--name NAME` | 컨테이너에 알아보기 쉬운 이름 지정 |
| `--rm` | 컨테이너의 주 프로세스가 끝나면 컨테이너 자동 삭제 |
| `-f`, `--force` | 실행 중인 컨테이너를 강제로 종료하고 삭제 |
| `--no-stream` | `docker stats`를 계속 갱신하지 않고 한 번만 출력 |

#### 이미지 이름과 태그

`nginx:alpine`은 `이미지이름:태그` 형식이다.

- `nginx`: 웹 서버 프로그램을 담은 이미지 이름
- `alpine`: 가벼운 Alpine Linux 기반 변형을 나타내는 태그
- 태그를 생략하면 일반적으로 `latest`가 사용되지만, 재현성을 위해 명시적인 태그 사용을 권장한다.

#### `run`, `start`, `exec` 차이

| 명령 | 대상 | 동작 |
|---|---|---|
| `docker run` | 이미지 | 새 컨테이너를 생성하고 실행 |
| `docker start` | 정지된 컨테이너 | 이미 존재하는 컨테이너를 다시 실행 |
| `docker exec` | 실행 중인 컨테이너 | 컨테이너 내부에서 별도 명령 실행 |

`docker run --rm hello-world`는 실행이 끝난 컨테이너를 자동 삭제한다. 따라서 이후 `docker start hello-world`를 실행해도 이름이 `hello-world`인 컨테이너가 존재하지 않아 재시작할 수 없다. `hello-world`는 이미지 이름일 뿐 자동으로 컨테이너 이름이 되지 않는다는 점도 구분해야 한다.

#### 종료 상태

- `Exited (0)`: 주 프로세스가 오류 없이 정상 종료
- `Exited (0이 아닌 값)`: 오류, 잘못된 사용법 또는 다른 비정상 상황으로 종료됐을 가능성이 있음
- 컨테이너는 주 프로세스가 끝나면 정지한다.

#### Ubuntu 컨테이너 명령

```bash
bash -lc 'pwd; ls -la; echo "hello from ubuntu"'
```

- `bash`: Bash 셸 실행
- `-l`: 로그인 셸처럼 환경을 초기화
- `-c`: 뒤의 문자열을 명령으로 실행
- 세미콜론(`;`): 여러 명령을 앞에서부터 순서대로 실행
- `sleep infinity`: 종료하지 않고 계속 대기하는 주 프로세스

### 4-10. Dockerfile 구성과 명령어

Dockerfile은 커스텀 Docker 이미지를 만드는 과정을 위에서 아래 순서로 작성한 텍스트 파일이다. 파일 이름은 확장자 없이 정확히 `Dockerfile`로 사용한다.

이 프로젝트는 `nginx:alpine`을 베이스 이미지로 사용하고, 직접 만든 `site/` 웹 페이지를 NGINX 기본 서비스 경로에 복사한다.

#### 이 프로젝트에 사용할 Dockerfile

```dockerfile
FROM nginx:alpine

LABEL org.opencontainers.image.title="developer-workspace-web"
LABEL org.opencontainers.image.description="Docker workstation mission web server"

COPY site/ /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost/ > /dev/null || exit 1
```

#### 명령별 의미

| 명령 | 의미 | 이 프로젝트에서의 목적 |
|---|---|---|
| `FROM nginx:alpine` | 커스텀 이미지의 출발점이 되는 베이스 이미지 지정 | 작은 Alpine Linux 기반 NGINX 웹 서버 사용 |
| `LABEL key="value"` | 이미지에 설명용 메타데이터 추가 | 이미지 이름과 과제 목적 기록 |
| `COPY site/ ...` | 빌드 컨텍스트의 파일을 이미지 내부로 복사 | 기본 NGINX 페이지를 직접 만든 웹 페이지로 교체 |
| `EXPOSE 80` | 컨테이너가 80번 포트를 사용한다는 정보 기록 | NGINX의 기본 HTTP 포트 문서화 |
| `HEALTHCHECK` | 컨테이너 안에서 서비스 정상 여부를 주기적으로 검사 | NGINX가 HTTP 응답을 반환하는지 확인 |

#### `FROM` — 베이스 이미지

```dockerfile
FROM nginx:alpine
```

- Dockerfile의 첫 번째 실행 명령이다.
- NGINX 설치와 기본 실행 설정을 직접 다시 만들지 않고 기존 이미지를 재사용한다.
- `nginx`는 이미지 이름, `alpine`은 태그다.
- 과제의 “기존 이미지 기반 커스텀 이미지 제작” 요구를 충족한다.

#### `LABEL` — 이미지 설명 정보

```dockerfile
LABEL org.opencontainers.image.title="developer-workspace-web"
LABEL org.opencontainers.image.description="Docker workstation mission web server"
```

- 프로그램 실행 동작에는 직접 영향을 주지 않는다.
- 이미지의 이름, 설명, 버전, 작성자 같은 정보를 기록하는 메타데이터다.
- `docker inspect developer-workspace-web:1.0`으로 확인할 수 있다.
- 개인 이메일이나 민감정보는 라벨에 넣지 않는다.

#### `COPY` — 웹 소스 복사

```dockerfile
COPY site/ /usr/share/nginx/html/
```

- 왼쪽 `site/`는 호스트의 빌드 컨텍스트 안에 있는 소스 디렉토리다.
- 오른쪽 `/usr/share/nginx/html/`은 컨테이너 이미지 내부의 NGINX 기본 문서 경로다.
- `site/index.html`과 `site/style.css`가 이미지 안으로 복사된다.
- `COPY`의 소스 경로는 Dockerfile 위치가 아니라 **빌드 컨텍스트**를 기준으로 해석한다.

저장소 루트에서 다음 명령을 실행하면 마지막 `.`이 빌드 컨텍스트가 된다.

```bash
docker build -t developer-workspace-web:1.0 .
```

따라서 현재 구조에서는 루트의 Dockerfile이 루트 아래 `site/`를 복사할 수 있다.

#### `EXPOSE` — 컨테이너 포트 문서화

```dockerfile
EXPOSE 80
```

- NGINX가 컨테이너 내부의 80번 포트를 사용한다는 정보를 이미지에 기록한다.
- `EXPOSE 80`만으로 호스트에서 접속할 수 있는 포트가 자동 생성되지는 않는다.
- 실제 연결은 실행할 때 `-p 호스트포트:컨테이너포트`로 설정한다.

```bash
docker run -d --name workspace-web -p 8080:80 developer-workspace-web:1.0
```

```text
호스트 localhost:8080 → 컨테이너의 80번 포트
```

#### `HEALTHCHECK` — 서비스 상태 점검

```dockerfile
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://localhost/ > /dev/null || exit 1
```

| 옵션 | 의미 |
|---|---|
| `--interval=30s` | 30초마다 상태 확인 |
| `--timeout=3s` | 한 번의 검사가 3초를 넘으면 실패 처리 |
| `--start-period=5s` | 시작 직후 5초 동안 준비 시간 허용 |
| `--retries=3` | 3번 연속 실패하면 `unhealthy` 처리 |
| `wget -qO-` | 응답 본문을 조용히 표준 출력으로 전달 |
| `> /dev/null` | 정상 응답 본문은 버리고 성공 여부만 사용 |
| `|| exit 1` | HTTP 요청이 실패하면 검사 실패 코드 반환 |

상태는 다음 명령으로 확인한다.

```bash
docker ps
docker inspect --format '{{json .State.Health}}' workspace-web
```

`HEALTHCHECK`는 과제의 필수 요구는 아니지만 커스텀 포인트로 설명하기 좋다. 처음 빌드가 복잡해지면 제외하고 기본 웹 서버부터 성공시킨 뒤 추가해도 된다.

#### 왜 `RUN`, `CMD`가 없는가?

| 명령 | 일반적인 역할 | 이 Dockerfile에서 생략하는 이유 |
|---|---|---|
| `RUN` | 이미지 빌드 중 패키지 설치나 파일 변경 | NGINX와 필요한 도구가 베이스 이미지에 이미 포함됨 |
| `CMD` | 컨테이너 실행 시 기본으로 시작할 명령 | `nginx:alpine` 이미지의 NGINX 실행 명령을 그대로 상속 |
| `ENTRYPOINT` | 컨테이너의 고정 실행 프로그램 지정 | 베이스 이미지 설정을 변경할 필요가 없음 |

필요하지 않은 명령을 억지로 추가하지 않고 베이스 이미지의 검증된 설정을 재사용하는 것이 더 단순하고 재현하기 쉽다.

#### 작성 후 검증 순서

```bash
# Dockerfile 내용 확인
cat Dockerfile

# 이미지 빌드
docker build -t developer-workspace-web:1.0 .

# 이미지 생성 확인
docker images developer-workspace-web

# 컨테이너 실행 및 포트 연결
docker run -d \
  --name workspace-web \
  -p 8080:80 \
  developer-workspace-web:1.0

# 실행 상태와 로그 확인
docker ps
docker logs workspace-web

# HTTP 응답 확인
curl -i http://localhost:8080
```

#### Dockerfile 작성 시 주의할 점

- Dockerfile은 저장소 루트에 둔다.
- 명령어는 대문자로 작성하면 일반 텍스트와 구분하기 쉽다.
- `site/`가 `.dockerignore`에 포함되지 않았는지 확인한다.
- `COPY`할 파일이 빌드 컨텍스트 안에 있어야 한다.
- 토큰, 비밀번호, 개인키, `.env`를 이미지에 복사하지 않는다.
- `EXPOSE 80`과 `docker run -p 8080:80`의 역할을 혼동하지 않는다.
- Dockerfile을 수정한 뒤에는 이미지를 다시 빌드해야 변경이 반영된다.

## 5. 단계별 실행 계획

### 1단계. 프로젝트와 실행 환경 확인

#### 할 일

- [x] Git 저장소를 만들고 기본 브랜치를 `main`으로 설정한다.
- [x] 예상 폴더 구조를 만든다.
- [x] OS, 쉘, 터미널, OrbStack, Docker, Git 버전을 확인한다.
- [x] 출력 결과를 README의 실행 환경 표에 기록한다.

#### 실행할 명령 예시

```bash
pwd
uname -a
sw_vers
echo "$SHELL"
orb version
docker --version
docker compose version
git --version
```

각 명령의 의미는 [4-2. 실행 환경 확인 명령](#4-2-실행-환경-확인-명령)에서 확인한다.

#### 완료 증거

- `README.md`의 실행 환경 항목
- `docs/logs/01-environment.txt`

---

### 2단계. 터미널 기본 조작 실습

#### 학습할 개념

- 절대 경로: 루트(`/`)부터 시작하는 전체 경로
- 상대 경로: 현재 위치를 기준으로 표현하는 경로
- `.`은 현재 디렉토리, `..`은 상위 디렉토리

#### 수행할 항목

- [x] 현재 위치 확인: `pwd`
- [x] 일반/숨김 파일 목록 확인: `ls`, `ls -la`
- [x] 디렉토리 이동: `cd`
- [x] 디렉토리 생성: `mkdir`, `mkdir -p`
- [x] 파일 생성: `touch`
- [x] 파일 내용 작성 및 확인: `printf`, `cat`
- [x] 파일 복사: `cp`
- [x] 이동 및 이름 변경: `mv`
- [x] 파일과 빈 디렉토리 삭제: `rm`, `rmdir`

#### 안전한 실습 흐름 예시

```bash
mkdir -p practice/terminal/source
cd practice/terminal
pwd
ls -la
touch source/hello.txt
printf 'developer workspace\n' > source/hello.txt
cat source/hello.txt
cp source/hello.txt copied.txt
mv copied.txt renamed.txt
mkdir empty-directory
rmdir empty-directory
rm renamed.txt
cd ../..
```

명령과 옵션은 [4-4. 터미널 명령과 옵션](#4-4-터미널-명령과-옵션), `>`와 `>>`의 차이는 [4-5. 리다이렉션과 표준 출력](#4-5-리다이렉션과-표준-출력)에서 확인한다.

#### 완료 증거

- 명령과 출력이 함께 있는 터미널 로그
- README에 절대 경로와 상대 경로의 차이 및 직접 사용한 예시

---

### 3단계. 파일과 디렉토리 권한 실습

#### 학습할 개념

| 권한 | 숫자 | 파일에서의 의미 | 디렉토리에서의 의미 |
|---|---:|---|---|
| `r` | 4 | 내용 읽기 | 내부 목록 확인 |
| `w` | 2 | 내용 수정 | 항목 생성·삭제 |
| `x` | 1 | 실행 | 디렉토리 진입 |

- `755` = 소유자 `rwx`, 그룹 `r-x`, 기타 사용자 `r-x`
- `644` = 소유자 `rw-`, 그룹 `r--`, 기타 사용자 `r--`

#### 수행할 항목

- [x] 파일 1개의 권한을 `755`에서 `644`로 변경하고 전/후를 확인한다.
- [x] 디렉토리 1개의 권한을 `700`에서 `755`로 변경하고 전/후를 확인한다.
- [x] 숫자 표기와 문자 표기를 모두 설명한다.

#### 실행할 명령 예시

```bash
mkdir -p practice/permissions/sample-dir
touch practice/permissions/sample.txt

# -d를 함께 사용하면 내부 목록이 아니라 디렉토리 자체를 확인한다.
ls -ld practice/permissions/sample-dir
ls -l practice/permissions/sample.txt

# 디렉토리를 소유자 전용 700으로 바꾼 뒤 755로 복구하여 비교한다.
chmod 700 practice/permissions/sample-dir
ls -ld practice/permissions/sample-dir
chmod 755 practice/permissions/sample-dir
chmod 644 practice/permissions/sample.txt

ls -ld practice/permissions/sample-dir
ls -l practice/permissions/sample.txt
```

#### 완료 증거

- 변경 전/후 `ls -l` 출력
- README의 `r/w/x`, `755`, `644` 설명

---

### 4단계. OrbStack 및 Docker 기본 점검

#### 사전 확인

- [x] OrbStack 애플리케이션을 실행한다.
- [x] Docker 컨텍스트가 OrbStack을 가리키는지 확인한다.
- [x] Docker 엔진 응답 여부를 확인한다.

#### 실행할 명령 예시

```bash
orb status
docker context ls
docker --version
docker info
docker run --rm hello-world
```

#### Docker 기본 운영 실습

```bash
docker pull nginx:alpine
docker images

docker run -d --name basic-nginx nginx:alpine
docker ps
docker ps -a
docker logs basic-nginx
docker stats --no-stream basic-nginx
docker stop basic-nginx
docker ps -a
docker rm basic-nginx
```

#### Ubuntu 컨테이너 실습

Ubuntu는 널리 사용되는 Linux 배포판이다. Ubuntu 이미지를 컨테이너로 실행하면 macOS 호스트와 격리된 Linux 사용자 공간에서 명령을 실습할 수 있다.

```bash
docker run --name ubuntu-once ubuntu:24.04 \
  bash -lc 'pwd; ls -la; echo "hello from ubuntu"'
docker ps -a
docker logs ubuntu-once

docker run -d --name ubuntu-running ubuntu:24.04 sleep infinity
docker exec ubuntu-running bash -lc 'pwd; echo "exec keeps PID 1 running"'
docker ps
docker rm -f ubuntu-running ubuntu-once
```

#### 관찰하여 기록할 내용

- `docker run`은 새 컨테이너를 만들어 실행한다.
- `docker exec`은 이미 실행 중인 컨테이너에서 추가 명령을 실행한다.
- 컨테이너의 주 프로세스가 끝나면 컨테이너도 종료된다.
- `attach`는 주 프로세스의 입출력에 연결하고, `exec`은 별도 프로세스를 실행한다.
- 이미지는 실행 전 설계도이며, 컨테이너는 그 이미지로 생성한 실행 인스턴스다.

#### 완료 증거

- `hello-world` 성공 출력
- `docker images`, `docker ps -a`, `docker logs`, `docker stats` 출력
- Ubuntu 내부에서 실행한 `ls`, `echo` 출력

---

### 5단계. Dockerfile 기반 커스텀 웹 서버 제작

#### 선택할 방식

방식 A인 `nginx:alpine` 베이스 이미지와 정적 웹 콘텐츠 교체 방식을 사용한다.

Dockerfile의 각 명령과 작성 이유는 [4-10. Dockerfile 구성과 명령어](#4-10-dockerfile-구성과-명령어)에서 확인한다.

#### 커스텀 포인트

- 기본 NGINX 페이지를 직접 만든 `site/` 콘텐츠로 교체
- 이미지의 목적과 관리 정보를 나타내는 OCI 라벨 추가
- 정적 파일만 포함하여 작은 이미지 유지
- 선택적으로 `HEALTHCHECK`를 추가하여 서비스 상태 점검

#### 구현할 파일

- [x] `site/index.html`
- [x] `site/style.css`
- [x] `Dockerfile`
- [x] `.dockerignore`

#### 빌드 및 실행 계획

```bash
docker build -t developer-workspace-web:1.0 .
docker images developer-workspace-web
docker run -d \
  --name workspace-web \
  -p 8080:80 \
  developer-workspace-web:1.0
docker ps
docker logs workspace-web
curl -i http://localhost:8080
```

#### 완료 증거

- 빌드 성공 로그
- 실행 중인 컨테이너 목록
- `curl` 응답
- 주소창에 `http://localhost:8080`이 보이는 브라우저 화면

---

### 6단계. 포트 매핑 검증

#### 설명할 내용

컨테이너의 네트워크는 호스트와 격리되어 있으므로, 외부에서 컨테이너 서비스에 접근하려면 호스트 포트와 컨테이너 포트를 연결해야 한다.

`-p 8080:80`의 의미:

```text
브라우저 또는 curl
        ↓
호스트 localhost:8080
        ↓ Docker 포트 매핑
컨테이너의 80번 포트(NGINX)
```

#### 수행할 항목

- [x] `8080:80`으로 실행하고 접속한다.
- [x] 가능하면 `8081:80`으로 두 번째 컨테이너를 실행해 같은 이미지의 재현성을 확인한다.

```bash
docker run -d \
  --name workspace-web-8081 \
  -p 8081:80 \
  developer-workspace-web:1.0
curl http://localhost:8080
curl http://localhost:8081
```

#### 완료 증거

- 포트가 포함된 브라우저 주소창과 웹 페이지가 함께 보이는 캡처
- `docker ps`의 `PORTS` 열
- 두 포트의 `curl` 응답

---

### 7단계. 바인드 마운트 변경 반영 검증

#### 설명할 내용

바인드 마운트는 호스트의 실제 디렉토리를 컨테이너 경로에 직접 연결한다. 호스트 파일을 수정하면 이미지를 다시 빌드하지 않아도 컨테이너에서 변경을 확인할 수 있다.

#### 실행 계획

```bash
docker run -d \
  --name workspace-bind \
  -p 8082:80 \
  --mount type=bind,source="$(pwd)/site",target=/usr/share/nginx/html,readonly \
  nginx:alpine

curl http://localhost:8082
```

그다음 `site/index.html`의 눈에 보이는 문구를 수정하고 다시 확인한다.

```bash
curl http://localhost:8082
docker logs workspace-bind
```

#### 완료 증거

- 변경 전/후의 파일 내용 또는 Git diff
- 변경 전/후의 브라우저 화면 또는 `curl` 응답
- 사용한 바인드 마운트 명령

---

### 8단계. Docker 볼륨 영속성 검증

#### 설명할 내용

Docker 볼륨은 컨테이너 생명주기와 분리된 Docker 관리 저장소다. 컨테이너를 삭제해도 볼륨을 삭제하지 않는 한 데이터가 남는다.

#### 실행 계획

```bash
docker volume create workspace-data
docker volume ls

docker run -d \
  --name volume-writer \
  --mount source=workspace-data,target=/data \
  ubuntu:24.04 sleep infinity

docker exec volume-writer \
  bash -lc 'echo "persistent-data" > /data/proof.txt && cat /data/proof.txt'

docker rm -f volume-writer

docker run --rm \
  --name volume-reader \
  --mount source=workspace-data,target=/data \
  ubuntu:24.04 cat /data/proof.txt

docker volume inspect workspace-data
```

#### 완료 증거

- 첫 번째 컨테이너에서 저장한 `persistent-data` 출력
- 첫 번째 컨테이너 삭제 로그
- 두 번째 컨테이너에서 같은 데이터가 출력되는 로그
- README의 바인드 마운트와 Docker 볼륨 차이 설명

> 과제 증거를 모두 확보하기 전에는 `docker volume rm workspace-data`를 실행하지 않는다.

---

### 9단계. Git 설정 및 GitHub/VSCode 연동

#### 주의 사항

전역 Git 사용자 이름과 이메일은 본인 정보를 사용해야 하므로 계획서에 실제 값을 적지 않는다. 공개하기 싫은 이메일이라면 GitHub의 noreply 이메일을 사용할 수 있다.

#### 수행할 항목

- [x] Git 사용자 이름과 이메일 설정
- [x] 기본 브랜치를 `main`으로 설정
- [x] Git 설정 결과에서 민감하거나 불필요한 정보를 제외하고 기록
- [x] 공개 GitHub 저장소 생성
- [x] 원격 저장소 연결
- [x] 최초 커밋과 푸시
- [x] `main` 브랜치 Ruleset 적용
- [x] VSCode에서 GitHub 로그인
- [x] VSCode Git Graph에서 `main`과 `origin/main` 연결 화면 캡처

#### 실행할 명령 예시

```bash
git config --global user.name "<GitHub 표시 이름>"
git config --global user.email "<공개 가능한 이메일 또는 noreply 이메일>"
git config --global init.defaultBranch main

git config --get user.name
git config --get user.email
git config --get init.defaultBranch

git init
git status
git add .
git commit -m "docs: initialize developer workspace project"
git remote add origin <GitHub 저장소 URL>
git push -u origin main
```

#### 완료 증거

- 안전하게 선별한 Git 설정 출력
- `git remote -v` 출력에서 토큰이 포함되지 않은 저장소 URL
- GitHub 저장소 화면
- VSCode 로그인 및 Source Control 연동 화면

---

### 10단계. 트러블슈팅 2건 이상 작성

문제를 일부러 꾸미지 말고 진행 중 실제로 발생한 문제를 아래 형식으로 기록한다.

```markdown
### 문제 1. 제목

- 현상:
- 원인 가설:
- 확인 명령:
- 확인 결과:
- 해결 또는 대안:
- 배운 점:
```

#### 발생 가능성이 높은 사례

- OrbStack이 실행되지 않아 `docker info`가 데몬 연결 오류를 반환함
- 이미 사용 중인 호스트 포트 때문에 컨테이너 실행이 실패함
- 같은 이름의 컨테이너가 남아 있어 이름 충돌이 발생함
- 잘못된 바인드 마운트 경로 때문에 파일이 보이지 않음
- Dockerfile의 `COPY` 경로나 빌드 컨텍스트가 잘못됨
- 권한 부족으로 파일을 읽거나 디렉토리에 진입하지 못함

#### 확인 명령 후보

```bash
orb status
docker info
docker ps -a
docker logs <컨테이너명>
docker inspect <컨테이너명>
lsof -nP -iTCP:8080 -sTCP:LISTEN
ls -la
pwd
```

---

### 11단계. README 작성

README는 다음 순서로 작성한다.

1. 프로젝트 개요와 미션 목표
2. 실행 환경
3. 전체 수행 체크리스트
4. 저장소 구조
5. 터미널 기본 조작 로그
6. 경로와 권한 개념 설명
7. OrbStack/Docker 설치 및 점검
8. Docker 기본 운영과 Ubuntu 컨테이너 실습
9. 커스텀 이미지와 Dockerfile 설명
10. 빌드 및 실행 방법
11. 포트 매핑 접속 검증
12. 바인드 마운트 변경 반영 검증
13. Docker 볼륨 영속성 검증
14. Git/GitHub/VSCode 연동
15. 트러블슈팅 2건 이상
16. 핵심 개념 정리
17. 재현 방법
18. 보안 및 개인정보 보호 확인

#### README에서 직접 답해야 하는 질문

- [x] 절대 경로와 상대 경로의 차이는 무엇인가?
- [x] 파일과 디렉토리에서 `r/w/x`는 각각 무엇을 의미하는가?
- [x] `755`와 `644`는 어떻게 해석하는가?
- [x] 이미지와 컨테이너의 차이는 무엇인가?
- [x] 기존 이미지로 커스텀 이미지를 어떻게 만드는가?
- [x] 포트 매핑은 왜 필요한가?
- [x] 바인드 마운트와 Docker 볼륨은 어떻게 다른가?
- [x] 컨테이너를 삭제해도 볼륨 데이터가 남는 이유는 무엇인가?
- [x] Git과 GitHub의 역할은 어떻게 다른가?
- [x] 동일 서비스를 다시 실행했을 때 어떻게 재현성을 확보하는가?

---

### 12단계. 재현 테스트 및 제출

#### 재현 테스트

- [x] 새 터미널에서 저장소 루트로 이동한다.
- [x] README의 명령을 위에서부터 다시 따라 해 본다.
- [x] Docker 이미지가 정상적으로 빌드된다.
- [x] 컨테이너가 정상적으로 실행된다.
- [x] `http://localhost:8080` 접속이 된다.
- [x] 바인드 마운트 변경이 반영된다.
- [x] 볼륨 데이터가 컨테이너 삭제 후에도 유지된다.
- [x] README의 모든 내부 링크와 이미지가 GitHub에서 열린다.

#### 보안 검사

아래는 예시 검사이며, 발견 결과는 직접 확인하고 안전한 값만 커밋한다.

```bash
git status
git diff --cached
git log --oneline --decorate -5
rg -n -i 'password|passwd|token|secret|api[_-]?key|private[_-]?key' .
```

#### 최종 제출 조건

- [x] GitHub 저장소 접근 권한이 과제 기준에 맞다.
- [x] 기본 브랜치가 `main`이다.
- [x] README 첫 화면에서 전체 결과와 증거 링크를 찾을 수 있다.
- [x] 명령과 출력 결과가 함께 기록되어 있다.
- [x] 브라우저 캡처에 주소창과 포트가 보인다.
- [x] 토큰, 비밀번호, 개인키, 인증 코드가 없다.
- [x] 저장소 링크를 다른 브라우저나 로그아웃 상태에서 확인했다.

## 6. 보너스 과제 진행 순서

필수 과제를 모두 끝낸 뒤 아래 순서로 진행한다.

1. 단일 NGINX 서비스를 `compose.yaml`로 실행
2. `docker compose up -d`, `ps`, `logs`, `down` 사용
3. 웹 서버와 보조 서비스로 멀티 컨테이너 구성
4. 서비스 이름을 이용한 컨테이너 간 통신 확인
5. 환경 변수를 이용해 설정과 코드를 분리
6. 필요하면 GitHub SSH 키 설정

보너스 과제 때문에 필수 과제의 증거 수집이나 README 완성이 늦어지지 않도록 한다.

## 7. 권장 진행 순서 요약

```text
환경 확인
→ 터미널 조작
→ 권한 실습
→ Docker 점검
→ 기본 컨테이너 운영
→ 웹 소스와 Dockerfile 작성
→ 이미지 빌드
→ 포트 접속
→ 바인드 마운트
→ 볼륨 영속성
→ Git/GitHub/VSCode 연결
→ 트러블슈팅 정리
→ README 완성
→ 재현·보안 검사
→ 제출
```

## 8. 다음 작업

계획서를 확인한 뒤 다음 순서로 실제 파일을 만든다.

- [x] `README.md` 기본 목차와 체크리스트 생성
- [x] `site/index.html`, `site/style.css` 작성
- [x] `Dockerfile`, `.dockerignore`, `.gitignore` 작성
- [x] 환경 확인부터 실제 명령을 실행하며 로그 수집 시작
