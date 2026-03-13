# Dotfiles

Ubuntu + Bash 기준의 개인 개발 환경 설정 저장소입니다.
쉘 설정, Git, tmux, vim, starship, mise, 그리고 부트스트랩 스크립트를 함께 관리합니다.

## 디렉토리 구조

```text
~/.dotfiles
├── bash
│   ├── aliases
│   ├── bashrc
│   ├── exports
│   └── functions
├── git
│   └── gitconfig
├── mise
│   └── config.toml
├── scripts
│   ├── bootstrap.sh
│   ├── install-packages.sh
│   └── symlink.sh
├── starship
│   └── starship.toml
├── tmux
│   └── tmux.conf
├── vim
│   └── vimrc
├── .gitignore
└── README.md
```

## 구성요소

- `bash/`
  - `bashrc`
  - `aliases`
  - `exports`
  - `functions`
- `git/`
  - `gitconfig`
- `mise/`
  - `config.toml`
- `starship/`
  - `starship.toml`
- `tmux/`
  - `tmux.conf`
- `vim/`
  - `vimrc`
- `scripts/`
  - `install-packages.sh`
  - `symlink.sh`
  - `bootstrap.sh`

## 설치

### 1. 저장소 클론

```bash
git clone <repo-url> ~/.dotfiles
```

### 2. 부트스트랩 실행

```bash
bash ~/.dotfiles/scripts/bootstrap.sh
```

### 3. 셸 적용

```bash
source ~/.bashrc
```

## 심볼릭 링크

`scripts/symlink.sh`는 아래 파일들을 홈 디렉토리 기준 경로로 연결합니다.

- `~/.bashrc`
- `~/.gitconfig`
- `~/.vimrc`
- `~/.tmux.conf`
- `~/.config/starship.toml`
- `~/.config/mise/config.toml`

수동 실행:

```bash
bash ~/.dotfiles/scripts/symlink.sh
```

## mise

전역 도구 버전은 `mise/config.toml`에서 관리합니다.

예시:

```toml
[tools]
python = "3.12"
uv = "latest"
```

적용 확인:

```bash
mise doctor
mise current
```

## Python 프로젝트 시작

새 Python 프로젝트를 시작할 때는 `mkpy` 함수를 사용할 수 있습니다.

```bash
mkpy myproject
```

수동으로 하려면:

```bash
mkdir myproject
cd myproject
mise use python@3.12 uv@latest
uv venv
source .venv/bin/activate
uv init --bare
```

## 포함된 셸 기능

- `mkcd <dir>`: 디렉토리 생성 후 바로 이동
- `extract <file>`: 압축 파일 해제
- `mkpy <project>`: Python 프로젝트 초기화

## tmux 요약

- `prefix`: `Ctrl-a`
- 마우스 사용 활성화
- `h`, `j`, `k`, `l` 패널 이동
- `H`, `J`, `K`, `L` 패널 크기 조절
- `r`로 설정 리로드

## 원칙

- 전역 도구 버전 관리는 `mise`
- Python 프로젝트 의존성 관리는 `uv` + `.venv`
- 셸 설정은 `bash/` 아래 파일로 분리 관리
- 복원은 스크립트로 자동화

## Git 저장소 초기화 또는 원격 연결

이미 git 저장소면 넘어가고, 아니면 아래 순서로 갑니다.

### 1. 저장소 초기화

```bash
cd ~/.dotfiles
git init
git branch -M main
```

상태 확인:

```bash
git status
```

### 2. `.gitignore` 점검 후 첫 커밋

먼저 .gitignore에 최소한 아래 정도는 있는지 보세요.

```gitignore
.DS_Store
.vscode/
*.swp
*.swo
```

그다음 커밋:

```bash
git add .
git commit -m "Initial dotfiles setup"
```

상태 확인:

```bash
git status
```

아무것도 없으면 깔끔합니다.

### 3. 원격 저장소 연결

GitHub 같은 원격 저장소를 만들었다면 연결:

```bash
git remote add origin <repo-url>
git push -u origin main
```

### 4. 실제 워크플로 검증: `mkpy`

이제 제일 중요한 실전 테스트입니다.

홈이나 작업 디렉토리에서:

```bash
mkdir -p ~/workspace
cd ~/workspace
mkpy testproj
```

그다음 확인:

```bash
pwd
ls -a
python --version
uv --version
```

기대 결과:

- 현재 위치가 `~/workspace/testproj`
- `.venv`가 생성됨
- `python`이 3.12 계열
- `uv`가 정상 동작

추가 확인:

```bash
cat mise.toml 2>/dev/null
ls -a
```

`mkpy` 함수 설계상 프로젝트 안에서 `mise use ...`를 실행하므로 로컬 설정 파일이 생길 수 있습니다.

## Example / Code

지금 바로 실행 순서만 추리면 이겁니다.

```bash
cd ~/.dotfiles
git init
git branch -M main
git add .
git commit -m "Initial dotfiles setup"
```

그 다음 테스트:

```bash
mkdir -p ~/workspace
cd ~/workspace
mkpy testproj
python --version
uv --version
ls -a
```

원격 저장소가 있으면 마지막에:

```bash
cd ~/.dotfiles
git remote add origin <repo-url>
git push -u origin main
```

## 참고

- Ubuntu에서는 `fd` 대신 `fd-find` 패키지가 설치될 수 있습니다.
- `bat` 명령은 Ubuntu에서 `batcat`으로 설치될 수 있어 alias로 보정합니다.
- `~/.local/bin`을 `PATH`에 추가해 사용자 로컬 명령을 우선 사용합니다.
