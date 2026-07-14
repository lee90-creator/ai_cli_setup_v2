AI CLI 설치 및 구독 연결 도우미 v2
AI CLI Setup & Subscription Connector v2
============================================================
한국어 안내문입니다. English guide: readme_en.txt

1. 이 도구는 무엇인가요?
------------------------------------------------------------
Windows PC에 다음 도구를 설치하고, 사용자가 본인의 AI 계정으로
로그인할 수 있도록 연결 창을 여는 간단한 설치 도우미입니다.

- Node.js LTS 및 npm: AI CLI 설치에 필요한 실행 환경
- Codex CLI: ChatGPT 계정 또는 OpenAI API 계정으로 사용하는 CLI
- Claude Code CLI: Claude 구독 또는 Anthropic Console 계정으로 사용하는 CLI
- kordoc: HWP/PDF 등 문서를 Markdown으로 추출하는 도구

이 저장소에는 AI 계정, API 키, 로그인 토큰이 포함되어 있지 않습니다.
로그인 정보는 각 공식 CLI가 사용자 PC에 직접 저장하며, 이 스크립트는
로그인 정보나 문서 내용을 수집·전송하지 않습니다.

2. 지원 환경과 준비물
------------------------------------------------------------
- Windows 10 또는 Windows 11
- 인터넷 연결
- PowerShell 5.1 이상
- 프로그램 설치 권한
- 사용할 서비스의 계정 및 이용 권한

계정 예시:
- Codex: Codex 사용 권한이 포함된 ChatGPT 플랜 또는 OpenAI API 계정
- Claude Code: Claude Pro/Max/Team/Enterprise 또는 Anthropic Console 계정

중요:
- 이 도우미 자체는 별도 요금을 청구하지 않습니다.
- ChatGPT/Claude 구독 사용량과 제한은 각 서비스 정책을 따릅니다.
- API 키 또는 Console 사용을 선택하면 해당 사업자의 API 사용료가
  별도로 발생할 수 있습니다.
- 회사 PC에서는 사내 보안정책 및 소프트웨어 설치정책을 먼저 따르세요.

3. 가장 쉬운 설치 방법
------------------------------------------------------------
1) 이 폴더 전체를 내려받아 압축을 풉니다.
2) setup_ai_cli.bat 파일을 더블클릭합니다.
3) Windows가 권한을 요청하면 내용을 확인한 뒤 승인합니다.
4) 설치가 끝나면 연결할 계정을 선택합니다.

   1) ChatGPT 계정 연결 - Codex
   2) Claude 계정 연결   - Claude Code
   3) 둘 다 연결
   0) 설치만 하고 로그인은 나중에 진행

5) 새 명령창 또는 브라우저가 열리면 해당 서비스의 공식 로그인 절차를
   완료합니다.

PowerShell 파일을 직접 실행할 수도 있지만 실행 정책에 막힐 수 있으므로
일반 사용자는 setup_ai_cli.bat 실행을 권장합니다. 배치 파일은 현재 실행에
한해 PowerShell 실행 정책을 우회하여 같은 폴더의 setup_ai_cli.ps1을
실행합니다.

4. 설치 동작
------------------------------------------------------------
스크립트는 다음 순서로 동작합니다.

1) npm이 없으면 winget으로 Node.js LTS 설치 시도
2) winget 설치가 불가능하면 nodejs.org의 최신 LTS MSI 설치 시도
3) npm 전역 패키지로 다음 도구 설치
   - @openai/codex
   - @anthropic-ai/claude-code
   - kordoc
4) 사용자가 선택한 공식 CLI의 로그인 창 실행
5) 설치된 버전 표시

이미 명령어가 설치되어 있으면 해당 도구를 다시 설치하거나 업데이트하지
않고 그대로 사용합니다.

5. 설치 확인
------------------------------------------------------------
설치가 끝난 뒤 새 PowerShell 창에서 다음 명령을 각각 실행할 수 있습니다.

node --version
npm --version
codex --version
claude --version
kordoc --version

로그인 상태 또는 실행 확인:

codex login status
claude

Claude 화면에서 로그인이 필요하면 /login을 입력하고, 종료하려면 /exit를
입력합니다.

6. 문제 해결
------------------------------------------------------------
[창이 바로 닫히는 경우]
- setup_ai_cli.ps1이 아니라 setup_ai_cli.bat을 실행하세요.
- 폴더 안에 setup_ai_cli.bat과 setup_ai_cli.ps1이 함께 있어야 합니다.
- PowerShell에서 폴더로 이동한 뒤 아래처럼 직접 실행하면 오류를 확인할 수
  있습니다.

  powershell -NoProfile -ExecutionPolicy Bypass -File .\setup_ai_cli.ps1

[npm 또는 Node.js 설치 실패]
- setup_ai_cli.bat을 마우스 오른쪽 버튼으로 눌러 관리자 권한으로 실행합니다.
- 그래도 실패하면 https://nodejs.org/en/download 에서 Node.js LTS를
  설치한 뒤 새 PowerShell 창에서 설치 도우미를 다시 실행합니다.

[codex, claude 또는 kordoc 설치 실패]
- 새 PowerShell 창에서 npm --version이 동작하는지 확인합니다.
- 사내망, VPN, 프록시 또는 보안 프로그램이 npm 접속을 차단하는지 확인합니다.
- 아래 명령으로 개별 설치를 다시 시도할 수 있습니다.

  npm install -g @openai/codex
  npm install -g @anthropic-ai/claude-code
  npm install -g kordoc

[명령어를 찾을 수 없다는 경우]
- 열려 있던 PowerShell/명령 프롬프트를 모두 닫고 새 창을 엽니다.
- Windows를 로그아웃하거나 재부팅한 뒤 다시 확인합니다.

[브라우저가 자동으로 열리지 않는 경우]
- 로그인 창에 표시되는 주소를 복사해 Chrome 또는 Edge 주소창에서 엽니다.
- 주소나 인증 코드는 다른 사람에게 공유하지 마세요.

7. 제거 방법
------------------------------------------------------------
PowerShell에서 다음 명령을 실행합니다.

npm uninstall -g @openai/codex
npm uninstall -g @anthropic-ai/claude-code
npm uninstall -g kordoc

Node.js까지 제거하려면 Windows 설정 > 앱 > 설치된 앱에서 Node.js를
제거합니다. CLI를 제거해도 각 서비스 웹사이트의 구독은 자동 해지되지
않습니다.

8. 보안 안내
------------------------------------------------------------
- GitHub에서 내려받은 setup_ai_cli.ps1 내용을 확인한 뒤 실행하세요.
- 로그인 토큰, API 키, 인증 코드 화면을 캡처하거나 공유하지 마세요.
- 출처를 알 수 없게 수정된 복사본은 실행하지 마세요.
- 이 스크립트는 nodejs.org 및 npm 패키지 저장소에서 프로그램을 내려받고
  전역 설치합니다. 실행 전 조직의 보안정책을 확인하세요.

9. 공식 문서
------------------------------------------------------------
- Node.js: https://nodejs.org/en/download
- Codex: https://github.com/openai/codex
- Codex 인증: https://developers.openai.com/codex/auth
- Claude Code 설치: https://code.claude.com/docs/en/setup
- kordoc: https://github.com/chrisryugj/kordoc

10. 구성 파일
------------------------------------------------------------
- setup_ai_cli.bat : 더블클릭용 Windows 실행 파일
- setup_ai_cli.ps1 : 실제 설치 및 로그인 연결 PowerShell 스크립트
- readme.txt       : 한국어 안내문
- readme_en.txt    : English guide

OpenAI, ChatGPT, Codex, Anthropic, Claude 및 kordoc은 각 소유자의 상표 또는
프로젝트입니다. 이 저장소는 해당 서비스의 공식 배포 저장소가 아니며,
공식 CLI 설치를 보조하는 독립적인 스크립트입니다.
