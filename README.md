# BuffloSiteTester v15 (0.15.0)

## v15: top empty space shows test running / finished (do not build v14 or older)

Bufflo: while a test runs, show "테스트 실행중" in the empty space at
the top, and when it ends show "종료".

- The empty space in the top menu bar (between the File/Edit/Tools/Help
  menus and the language/theme pickers) now shows a pill:
  **● 테스트 실행중 · Ns** (pulsing, elapsed seconds) while a test
  runs, then **■ 테스트 종료 · HH:MM:SS** when it finishes.
  Failures read **■ 테스트 종료 (실패)**; pressing Stop shows
  **● 테스트 중단 중…** until it actually stops, then
  **■ 테스트 종료 (중단)**. English: Test running / Test finished.
- It is driven by the backend, not just this screen: the new
  `test_status` command reports running/started/finished/last result,
  and the screen polls it every second. Scheduled runs (and, in
  Docker, runs started from another browser) show up too. Reloading
  after a run still shows the last 종료 with its finish time.
- Footer `bufflositetester-v15 · v0.15.0`. DB and settings unchanged;
  only the screen plus the run-state tracking in Rust changed.

# BuffloSiteTester v14 (0.14.0)

## v14: history split into its own tab, top icon buttons fixed while scrolling (do not build v13 or older)

Bufflo: split history into its own tab too, and keep the top icon
buttons fixed while scrolling.

- Right side is now five tabs — ⚙ Settings / 📊 Result (charts only) /
  🕘 History (domain chips + grouped list; click a row to jump to its
  Result) / 📈 Statistics / ⏰ Schedule. Run finishing still goes to
  Result; Load still goes to Settings; chosen tab is remembered.
- The whole top block (File/Edit/Tools/Help menu, icon toolbar,
  search row) is sticky at the top, and the tab bar sticks right
  under it; the saved-sites column sticks under it too. Height is
  measured in JS (`--topfix-h`) so wrapping toolbars stay correct.
- Footer `bufflositetester-v14 · v0.14.0`. Screen-only change; Rust
  code, DB and settings unchanged.

## v13: saved-site cards fixed, four tabs, history by domain, engine text hidden (do not build v12 or older)

Bufflo: fix the broken saved-site design, split the rest into four
tabs (Settings / Result / Statistics / Schedule), let history be viewed
grouped by domain, and hide the engine vendor text.

- **Saved sites redesigned as cards**: 🌐 icon box, site name (one line,
  ellipsis), domain in accent, URL on one line (full URL in the tooltip),
  page/selected/date chips, and a full-width Load button with delete
  beside it. The loaded site is highlighted. A count badge sits in the
  header. Nothing wraps letter by letter or squeezes the buttons.
- **Right side is four tabs**: ⚙ Settings (load-test settings only) ·
  📊 Result (result charts + history) · 📈 Statistics (history
  statistics, charts redraw when the tab opens) · ⏰ Schedule (schedule
  time/interval + list). Finishing a run switches to Result; loading a
  saved site switches to Settings. The toolbar/menu Schedule button
  first opens the Schedule tab so the time picker is visible; pressing
  it there adds the schedule. The chosen tab is remembered.
- **History grouped by domain**: domain filter chips (All domains +
  one chip per domain with counts) above the history, and group header
  rows per domain with run count and average req/s · ms · success.
  Picking a chip shows only that domain. Search still filters, and
  empty group headers hide.
- **Engine vendor text hidden from the screen**: the info text in the
  search row is gone, the engine choice reads "Fast (default)" /
  "Built-in", and history/result rows no longer name the engine. The
  engine itself and the stored DB value are unchanged, so existing
  history and saved settings keep working.
- BuffloZip v25 sizes, hover tooltips, themes, and the bottom version
  (`bufflositetester-v14 · v0.14.0`) are unchanged.

No feature changes: crawl fixes, saved sites/subpages, JSON/CSV export,
schedules, statistics, and the SQLite DB are exactly as in v12.
Screen layout + version strings only.

# BuffloSiteTester v12 (0.12.0)

## v12: menu bar, search below, two columns with Settings/Result tabs (do not build v11 or older)

Bufflo: search input below, menu on top, saved-site info on the left,
settings and result as tabs on the right — change to two columns.

- **Top is a menu bar**: File (save site/pages, export JSON/CSV/selected) ·
  Edit (select all/none, refresh) · Tools (run/stop/find pages/schedule) ·
  Help (how to use, about), with language + 🎨 theme on the right.
  Program name stays in the title bar only. Menu items press the same
  toolbar buttons, so behaviour cannot diverge.
- **Search input moved below the toolbar**: full-width row with 🔍 and
  the oha info on the right (was centered in the top bar).
- **Two columns**: left = saved sites (widened 260→320px, sticky; site
  names no longer wrap letter by letter), right = **⚙ Settings / 📊 Result
  tabs**. Settings tab: load-test settings + schedules. Result tab:
  result charts + history + history statistics (charts now flow
  side-by-side in the wider column). Finishing a run (or Run-now on a
  schedule) switches to the Result tab; loading a saved site switches
  back to Settings. The chosen tab is remembered.
- BuffloZip v25 sizes, hover tooltips, themes, and the bottom version
  (`bufflositetester-v12 · v0.12.0`) are unchanged.

No feature changes: vendored oha 1.16.0 source build, crawl fixes,
saved sites/subpages, JSON/CSV export, schedules, statistics, and the
SQLite DB are exactly as in v11. Screen layout + version strings only.

# BuffloSiteTester v11 (0.11.0)

## v11: common screen spec v2 — BuffloZip v25 sizes, tooltips only (do not build v10 or older)

Bufflo: the v10 big-icon/15px sizing was too big; BuffloZip v25 size is
right, keep only the tooltips, and do not put the program name before
the menu/toolbar. So v11 reverts the sizing to BuffloZip v25 and keeps
everything else from v10:

- Body text 15px → **13px**; toolbar icons 29px → **20px** with 13px
  labels under them (BuffloZip v25 toolbar: padding 4px 12px, gap 2px,
  transparent border, hover panel). The 64×58px minimum button size is gone.
- **Program name removed from the top bar** (no `🚀 BuffloSiteTester`
  heading before the toolbar; the window title still says
  BuffloSiteTester). Top bar is now search (center, pill, max 340px) +
  oha info + language + 🎨 theme on the right, padding 4px 8px.
- **Hover tooltips kept** exactly as in v10 (`data-tip`, localized,
  shown on hover) — that is the only part of the big-icon spec retained.
- Cards/tables/lists tightened to the same scale (card padding 14→10px,
  table 13px with 4px row padding, saved-site rows 6px, status bar
  4px 10px, version footer 10px). Left saved-sites / center lists /
  right statistics structure is unchanged.
- App icon unchanged: it is a speedometer gauge with a lightning bolt —
  the load-test function reads at a glance, no animal-face element.

No feature changes: vendored oha 1.16.0 source build, crawl fixes,
saved sites/subpages (`save_pages` args), JSON/CSV export, schedules,
statistics, and the SQLite DB are exactly as in v10. Screen sizing +
version strings only.

# BuffloSiteTester v10 (0.10.0)

## v10: unified screen — big icons + list layout (do not build v9 or older)

Same screen spec as the other Bufflo programs: top bar (logo left, search
center, language + 🎨 theme right), a big-icon toolbar (Run highlighted,
Stop / Find pages / Save site / Save pages / Schedule / JSON / CSV /
Selected / Refresh, 29px icons with labels and hover tooltips), left
saved-sites sidebar, center lists (subpages with status badges, history,
schedules — empty states with big icons), right result + history
statistics panel, bottom status bar with `bufflositetester-v10 · v0.10.0`
in the corner. Center search filters sites/pages/history/schedules.
8 themes kept (cafe caramel default), body text 15px.

No feature changes: vendored oha 1.16.0 source build, crawl fixes, saved
sites/subpages (`save_pages` args), JSON/CSV export, schedules,
statistics, and the SQLite DB are exactly as in v9. Screen files +
version strings only.

# BuffloSiteTester v9 (0.9.0)

## v8: saved sites/subpages, result export, schedules, statistics (do not build v7 or older)

- **Saved site URLs**: the Save button and every crawl/run/schedule save the
  site URL + test settings in SQLite (`saved_sites`). Load a saved site to
  refill the form. Cookie/Authorization/API-key headers are never saved.
- **Saved subpages**: found subpages and their checked state are saved per
  site (`saved_pages`), automatically after crawl and with the Save subpages
  button. Loading a site restores the page list and selection.
- **Saved results**: every run stays in `test_runs`; export all history or
  the selected result as JSON/CSV (download + file under the data
  `exports/` folder).
- **Schedules**: existing one-time/interval schedules, plus pause/resume
  and run-now buttons and last-run display. Saved subpage selection is
  included in the schedule.
- **History statistics**: total runs, saved sites/pages, estimated requests,
  average/best req/s, average response/success, by-URL table, runs-by-day
  and recent-response charts.

Existing history/schedule DB (`~/.local/share/bufflositetester/tests.db`)
is kept; new tables are added automatically. Do not delete it.

# BuffloSiteTester v7 (0.7.0)

## v7: subpage crawl fixes, same as Docker v1 (do not build v6 or older)

Some sites' subpages were found and others were not. The fixes that first
landed in BuffloSiteTester Docker v1 are now in Desktop too, so the pair
matches (`src-tauri/src/crawl.rs` is the same logic as Docker v1):

- Browser-like User-Agent/Accept headers and cookies kept across requests
  and redirects; one retry on connection errors and 429/503
- The test's "Allow invalid cert" option now also applies to crawling
- JS bundles on another host (CDN) are read too (deduped, max 40), with
  routes resolved against the original site
- `<base href>`, iframe/frame, meta refresh, and onclick navigation
- Escaped routes (`\/news`), relative navigation
  (`location.href='news.html'`), and Korean/@/parenthesis paths kept
- A large sitemap no longer eats the whole max-pages budget; start-page
  links go first
- Same page via www/port/tracking parameters is counted once; links
  survive a redirect to a subdomain; `.xml.gz` sitemaps are read
- Crawl diagnostics now also show the blocked/auth (401/403/429) count

Screen, icon, themes, and the vendored oha 1.16.0 source build are
unchanged from v6. History/schedule DB is untouched.

## Previous: v6 dedicated speedometer icon, no feature changes

New app icon so BuffloSiteTester is easy to tell apart from the other
Bufflo programs: a speedometer gauge (cyan/lime/yellow/red zones, needle
in the red) with a lightning bolt and speed lines on a violet-to-orange
gradient. It replaces the old beige/navy gauge that looked like the other
Bufflo apps. Icons are RGBA PNGs at 32/128/256/512 px in
`src-tauri/icons/`; `tauri.conf.json` bundles all four (AppImage/deb), and
`install-appimage.sh` copies the 512 px icon for the `.desktop` entry
(whose Comment/Categories were also fixed from TreeMap/FileManager to
website load tester / Network). No features changed: the vendored
oha 1.16.0 source and all app logic are exactly as in v5.

## Previous: v5 subpage crawl actually finds JS-built sites

v4 only followed `<a href>` links in HTML plus sitemap.xml, so sites whose
menus are built by JavaScript (SPA) showed only the start page. v5 also reads
routes from inline scripts and same-host JS files (`"/news"`, `path: "ranking"`,
`#/focus` hash routes), follows form/frame/button targets, treats
http->https and www/non-www as the same site, accepts URLs without a scheme,
tries more sitemap names, and shows crawl diagnostics (start status, HTML
links, JS files/routes) under the result.


> v4: crawl-all-subpages. Tick "Test all subpages (crawl)" and the app
> follows same-host links plus `sitemap.xml` (and `Sitemap:` lines in
> `robots.txt`) from the start URL to find every subpage, then load-tests
> each page with the same settings, one history entry per page. Use
> "🔎 Find subpages" first to preview the list and pick pages. Do not build v3.

Website load test desktop app (Rust + Tauri). Formerly the standalone `site-tester`
web server; now a separate desktop program again. Many concurrent visitors hit
one URL at once and you see requests/sec, latency percentiles, status codes,
and history.

## oha 1.16.0 source included, built together

The complete **oha 1.16.0 source** (https://docs.rs/crate/oha/1.16.0/source/src/,
MIT, see `vendor/oha-1.16.0/LICENSE`) is vendored in `vendor/oha-1.16.0/`.
`src-tauri/Cargo.toml` depends on it by path:

```toml
oha = { path = "../vendor/oha-1.16.0" }
```

So building BuffloSiteTester compiles oha from that source and links it into
the app as a library (`oha::Opts` / `oha::run`). There is no separate oha
binary to find and nothing to install: no `OHA_BIN`, no PATH lookup, no
`cargo install oha` button. The result JSON is the same
`--output-format json` shape as the oha CLI. The stop button aborts the
in-app oha task. HTTP/2 and invalid-certificate options work on this engine.
See `vendor/README.md` for exactly what was vendored.

## Engines

- **oha 1.16.0 (source included)** — recommended, described above.
- **Built-in** — our own thread-based engine producing the same result shape.
  It does not support HTTP/2 or invalid certificates.

## Features

- **Crawl all subpages (v4)**: same-host link crawl + `sitemap.xml` /
  `robots.txt` Sitemap entries, max pages / max depth, preview list with
  per-page status/title and checkboxes, then test every selected page
  (assets, external hosts, and logout/delete links are skipped; pages
  with status >= 400 are listed but not auto-tested)
- Presets (200/50, 1k/50, 10k/100, 30s/50), by request count or by duration
- Concurrent visitors, repeat, QPS limit (oha adds `--latency-correction`)
- Method, headers, body, Content-Type, timeout, redirect limit,
  insecure / HTTP/2 / disable keep-alive (oha engine)
- Stop button, elapsed timer, big-load confirmation
- Result cards + response-time histogram, latency percentiles, status codes, errors
- History and schedules in SQLite (`~/.local/share/bufflositetester/tests.db`),
  same `test_runs` / `test_schedules` tables as the original site-tester
- Themes (8, cafe caramel default), English / 한국어, version in the bottom corner

Only test sites you own or have permission to test.

## Build

```bash
./build-appimage.sh --install-deps --install
# quick test without AppImage:
./build-fast.sh
```

Building the app also builds the vendored oha source. The first build takes
longer because oha and its dependencies compile too; later builds reuse the
cargo target cache. Rust 1.88 or newer is required (oha 1.16.0 requirement),
and `cmake` + a C compiler are needed to build oha's native dependencies
(`--install-deps` installs them).

---

# BuffloSiteTester v9 (0.9.0) (한국어)

## v8: 사이트·하위 페이지 저장, 결과 내보내기, 예약, 기록 통계 (v7 이하는 빌드하지 마세요)

- **사이트 URL 저장**: 저장 버튼과 크롤/실행/예약 때마다 사이트 URL과 테스트
  설정이 SQLite(`saved_sites`)에 저장됩니다. 저장한 사이트를 불러오면
  입력칸이 그대로 채워집니다. 쿠키·인증·API 키 헤더는 저장하지 않습니다.
- **하위 페이지 저장**: 찾은 하위 페이지와 체크 상태가 사이트별로
  저장되고(`saved_pages`), 크롤 후 자동 저장과 저장 버튼 둘 다 됩니다.
  사이트를 불러오면 페이지 목록과 선택이 복원됩니다.
- **테스트 결과 저장**: 실행 결과는 기존 `test_runs`에 남고, 전체 이력이나
  선택한 결과를 JSON/CSV로 내보낼 수 있습니다(다운로드 + 데이터 폴더
  `exports/`에 파일 저장).
- **예약 실행**: 기존 1회/주기 예약에 일시정지·다시 켜기·지금 실행 버튼과
  마지막 실행 표시를 더했습니다. 저장한 하위 페이지 선택도 포함됩니다.
- **기록 통계**: 전체 실행, 저장 사이트/페이지, 추정 총 요청, 평균/최고
  req/s, 평균 응답/성공률, 사이트별 표, 날짜별 실행 수와 최근 응답 차트.

기존 이력/예약 DB(`~/.local/share/bufflositetester/tests.db`)는 그대로
쓰고 새 테이블만 자동 추가됩니다. 지우지 마세요.

# BuffloSiteTester v7 (0.7.0) (한국어)

## v7: 하위 페이지 크롤 수정, Docker v1과 동일 (v6 이하는 빌드하지 마세요)

어떤 사이트는 하위 페이지가 되고 어떤 사이트는 안 됐습니다. 먼저
BuffloSiteTester Docker v1에 들어간 수정을 Desktop에도 그대로 넣어서
짝 버전이 맞습니다(`src-tauri/src/crawl.rs`가 Docker v1과 같은 로직):

- 브라우저와 같은 User-Agent/Accept 헤더, 요청·리다이렉트 사이 쿠키
  유지, 연결 오류·429·503은 1회 재시도
- 테스트의 '자체서명 인증서 허용'이 크롤에도 적용됨
- 다른 호스트(CDN) JS 번들도 읽어 경로 추출(중복 제거·최대 40개),
  경로는 원래 사이트 기준으로 해석
- `<base href>`, iframe/frame, meta refresh, onclick 이동
- 이스케이프된 경로(`\/news`), 상대 이동
  (`location.href='news.html'`), 한글·@·괄호 경로 유지
- 큰 sitemap이 최대 페이지 수를 다 먹지 않음(시작 페이지 링크 먼저)
- www/포트/추적 파라미터만 다른 같은 페이지는 한 번만 셈, 하위
  도메인 리다이렉트 시 링크 유지, `.xml.gz` sitemap 읽음
- 크롤 진단에 차단/인증(401/403/429) 수 표시 추가

화면·아이콘·테마와 포함된 oha 1.16.0 소스 빌드는 v6 그대로입니다.
이력/예약 DB는 건드리지 않습니다.

## 이전: v6 전용 속도계 아이콘, 기능 변경 없음

다른 Bufflo 프로그램과 확실히 구별되도록 아이콘을 바꿨습니다.
보라→주황 그라데이션 위에 속도계 게이지(청록/연두/노랑/빨강 구간,
바늘은 빨강 구간)와 번개, 속도선을 넣었고, 다른 앱과 비슷하던
베이지/곤색 게이지는 없앴습니다. 아이콘은 `src-tauri/icons/`의
32/128/256/512px RGBA PNG이고, `tauri.conf.json`이 네 개를 모두
번들(AppImage/deb)하며, `install-appimage.sh`는 `.desktop`용으로
512px 아이콘을 복사합니다(.desktop 설명/분류도 TreeMap/파일관리자에서
웹사이트 부하 테스트/Network로 고쳤습니다). 기능은 그대로입니다:
포함된 oha 1.16.0 소스와 앱 로직은 v5와 동일합니다.

## 이전: v5 하위 페이지 검색이 JS 사이트에서도 찾습니다

v4는 HTML의 `<a href>` 링크와 sitemap.xml만 따라가서, 메뉴를 JS로 만드는
사이트(SPA)는 시작 페이지만 나왔습니다. v5는 인라인 스크립트와 같은 호스트
JS 파일 안 경로(`"/news"`, `path: "ranking"`, `#/focus` 해시 라우트)까지
읽고, 폼/프레임/버튼 대상도 따라가며, http->https 이동과 www 유무를 같은
사이트로 보고, 스킴 없는 주소도 받으며, sitemap 이름을 더 시도하고, 결과
아래에 진단(시작 상태·HTML 링크 수·JS 파일/경로 수)을 보여줍니다.


> v4: 하위 페이지 전부 테스트. "하위 페이지 전부 테스트 (크롤)"을 켜면
> 시작 URL에서 같은 호스트 링크와 `sitemap.xml`(`robots.txt`의 `Sitemap:`
> 포함)을 따라가 하위 페이지를 전부 찾고, 같은 설정으로 페이지마다
> 부하 테스트해 이력에 페이지별로 저장합니다. "🔎 하위 페이지 검색"으로
> 먼저 목록을 보고 고를 수도 있습니다. v3는 빌드하지 마세요.

웹사이트 부하 테스트 데스크톱 앱(Rust + Tauri)입니다. 원래 따로 있던
`site-tester` 웹서버를 다시 별도 프로그램으로 만들었습니다. 접속자 많이
한꺼번에 한 주소에 접속시켜 초당 처리량, 지연 시간 분포, 상태 코드,
이력을 봅니다.

## oha 1.16.0 소스 포함, 같이 빌드

**oha 1.16.0 소스 전체**(https://docs.rs/crate/oha/1.16.0/source/src/,
MIT, `vendor/oha-1.16.0/LICENSE` 참고)가 `vendor/oha-1.16.0/`에 들어
있습니다. `src-tauri/Cargo.toml`이 path 의존성으로 참조합니다.

```toml
oha = { path = "../vendor/oha-1.16.0" }
```

그래서 BuffloSiteTester를 빌드하면 그 소스에서 oha가 같이 컴파일돼
앱 안에 라이브러리(`oha::Opts` / `oha::run`)로 들어갑니다. 따로 찾을
oha 실행 파일도, 설치할 것도 없습니다. `OHA_BIN`도, PATH 찾기도,
`cargo install oha` 설치 버튼도 없습니다. 결과 JSON은 oha CLI의
`--output-format json`과 같은 모양입니다. 중단 버튼은 앱 안에서 도는
oha 작업을 abort합니다. HTTP/2와 자체서명 인증서 허용은 이 엔진에서
됩니다. 무엇을 넣었는지는 `vendor/README.md`에 적어뒀습니다.

## 엔진

- **oha 1.16.0 (소스 포함)** — 권장, 위 설명대로입니다.
- **내장** — 우리가 만든 스레드 기반 엔진입니다. 결과 모양은 oha와
  같지만 HTTP/2와 자체서명 인증서는 안 됩니다.

## 기능

- **하위 페이지 전부 테스트 (v4)**: 같은 호스트 링크 크롤 + `sitemap.xml` /
  `robots.txt` Sitemap 항목, 최대 페이지 수/깊이, 상태·제목이 나오는
  미리보기 목록에서 체크해 고르기, 고른 페이지마다 테스트
  (이미지·CSS 등 자산, 외부 호스트, 로그아웃/삭제 링크는 제외하고
  상태 400 이상 페이지는 목록에만 나오고 자동 테스트에서는 빠집니다)
- 프리셋(200/50, 1k/50, 10k/100, 30초/50), 요청 수/시간 기준
- 동시 접속자, 반복, QPS 제한(oha는 `--latency-correction` 추가)
- 방식, 헤더, 본문, Content-Type, 제한시간, 리다이렉트 한도,
  자체서명 허용 / HTTP/2 / keep-alive 끄기(oha 엔진)
- 중단 버튼, 경과 시간, 큰 부하 확인 창
- 결과 카드와 응답 시간 히스토그램, 지연 분포, 상태 코드, 오류
- 이력과 예약을 SQLite(`~/.local/share/bufflositetester/tests.db`)에 저장,
  원래 site-tester와 같은 `test_runs` / `test_schedules` 테이블
- 테마 8종(카페 카라멜 기본), English / 한국어, 하단 구석 버전 표시

내 사이트이거나 허락받은 사이트만 테스트하세요.

## 빌드

```bash
./build-appimage.sh --install-deps --install
# AppImage 없이 빠른 테스트:
./build-fast.sh
```

앱을 빌드하면 포함된 oha 소스도 같이 빌드됩니다. 첫 빌드는 oha와 그
의존성까지 컴파일하느라 더 오래 걸리고, 다음 빌드부터는 cargo 캐시를
씁니다. Rust 1.88 이상(oha 1.16.0 요구사항)과, oha의 네이티브
의존성을 빌드할 `cmake`와 C 컴파일러가 필요합니다(`--install-deps`가 설치합니다).
