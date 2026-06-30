# 나들목 고등학교 프로토타입

Godot 4.5에서 실행할 수 있는 `나들목 고등학교` 전투/지도 프로토타입입니다.
현재 구조는 시작 화면 이후 마을 이동 없이, 슬더스식 루트 지도에서 노드를 고르고 전투/이벤트를 진행합니다.

## 실행

Godot에서 이 폴더의 `project.godot`을 열고 `F5` 또는 `F6`으로 실행합니다.

## 시작 플로우

게임을 시작하면 다음 순서로 진행됩니다.

1. 타이틀 화면
2. 나들목고에서 벌어진 이세계 전송 스토리
3. 고아영 고정 시작
4. 루트 지도 진입
5. 전투, 미지, 상점, 휴식, 보상 노드 진행

조작:

- 진행: `Enter`, `Space`, `Z`
- 지도/메뉴 선택: 방향키 또는 `WASD`
- 선택 확정: `Enter`, `Space`, `Z`
- 확인 취소/닫기: `Backspace`, `Esc`

시작 플로우가 끝나면 바로 `ProgressionMap`이 열립니다.
동료와 스킬은 지도 진행 중 보상/이벤트로 추가되는 구조입니다.

타이틀은 다음 애셋을 조합해서 그립니다.

- 배경: `assets/title_school_portal_background.png`
- 게임 이름: `assets/title_text_nadeulmok_high_school.png`
- 시작 버튼: `assets/title_button_start.png`

인트로 컷씬은 `assets/cutscenes/intro_classroom_portal.png`를 배경으로 사용하고, 대사창과 한글 대사는 Godot 코드에서 따로 그립니다.

프로젝트 폴더 이름은 `anger-mon`이지만, 게임 이름은 `나들목 고등학교`입니다.

## 현재 게임 구조

- `scripts/progression_map.gd`: 루트 지도, 노드 보상, 휴식/강화, 동료 획득 흐름
- `scripts/battle_view.gd`: 파판식 턴 전투, 행동 예약, 턴 종료 후 일괄 실행
- `scripts/student_database.gd`: 학생 데이터, 기본 스킬셋, 대미지 계산
- `scripts/hud.gd`: 학생 보유 목록과 스킬 정보 팝업

## 전투 메모

- 아군 행동을 먼저 예약하고, `턴 종료`를 누르면 아군 행동 → 적 행동 순서로 실행됩니다.
- 대미지 타입은 `물리`, `마법`, `고정` 세 가지입니다.
- 체력은 다음 전투로 이월되고, 휴식 전까지 유지됩니다.
- 전투 승리 후 레벨업과 스킬 보상을 처리합니다.
