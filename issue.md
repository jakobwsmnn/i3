# i3 Codebase TODOs, FIXMEs, and Potential Bugs

This document catalogs actionable items found in the i3 window manager codebase - TODOs, FIXMEs, and potential bugs that could be addressed.

---

## High-Priority Issues

### 1. Memory Leak in XCB Connection
- **File:** `i3bar/src/xcb.c:1336`
- **Issue:** `/* FIXME: xcb_connect leaks memory */`
- **Impact:** Memory leak in critical X11 connection initialization
- **Effort:** Medium

### 2. Dimension Handling Bug in Pixmap Creation
- **File:** `src/x.c:1062-1064`
- **Issue:**
  ```c
  /* TODO: This is probably a bug in the condition above as we should
   * never enter this path for height == 0. Also, we should probably
   * handle width == 0 the same way. */
  ```
- **Impact:** Potential rendering issues with zero-dimension pixmaps
- **Effort:** Medium

### 3. Potential NULL Dereference in gaps.c
- **File:** `src/gaps.c:24-25`
- **Issue:** `TAILQ_FIRST()` called twice and dereferenced without NULL check:
  ```c
  (TAILQ_FIRST(&(workspace->nodes_head))->layout == L_TABBED ||
   TAILQ_FIRST(&(workspace->nodes_head))->layout == L_STACKED)
  ```
- **Impact:** Crash if node list is empty
- **Effort:** Low - add NULL check

### 4. XKB Group Validation
- **File:** `src/bindings.c:128`
- **Issue:** `ELOG("BUG: xkb_current_group (= %d) outside of [XCB_XKB_GROUP_1..XCB_XKB_GROUP_4]\n", xkb_current_group);`
- **Impact:** Keyboard binding issues with invalid XKB state
- **Effort:** Medium

---

## Medium-Priority Issues

### 5. JSON Parsing Error Handling (4 locations)
- **Files:**
  - `i3bar/src/workspaces.c:268`
  - `i3bar/src/mode.c:110`
  - `i3bar/src/outputs.c:276`
  - `i3bar/src/config.c:416`
- **Issue:** All have `/* FIXME: Proper error handling for JSON parsing */`
- **Impact:** Silent failures when parsing malformed JSON
- **Effort:** Low-Medium per file

### 6. IPC Error Handling
- **Files:**
  - `i3bar/src/ipc.c:45` - `/* TODO: Error handling for command replies */`
  - `i3bar/src/ipc.c:65` - `/* TODO: Error handling for subscribe commands */`
- **Impact:** Silent failures in IPC communication
- **Effort:** Medium

### 7. Unsafe strcpy() Operations (6 locations)
- **Files:**
  - `src/config_parser.c:339, 351, 686, 810`
  - `src/commands_parser.c:299, 306`
- **Issue:** Using `strcpy()` without bounds checking
- **Impact:** Potential buffer overflow
- **Effort:** Low - replace with `strncpy()` or `strlcpy()`

### 8. NULL Dereference in click.c (4 locations)
- **File:** `src/click.c:212, 240, 270, 408`
- **Issue:** `TAILQ_FIRST()` return values used without NULL checks
- **Effort:** Low - add NULL checks

---

## Large Refactoring Tasks

### 9. Default Command Replies (28+ locations)
- **File:** `src/commands.c`
- **Lines:** 288, 308, 335, 367, 586, 798, 852, 886, 900, 926, 959, 978, 990, 1166, 1205, 1238, 1322, 1357, 1425, 1507, 1591, 1622, 1649, 1690, 1887, 1933, 2014, 2367, 2531
- **Issue:** `// XXX: default reply for now, make this a better reply`
- **Impact:** Commands return placeholder success instead of proper structured responses
- **Effort:** High (many locations, need to design proper replies)

### 10. Recursive Walking Code Cleanup
- **File:** `src/workspace.c:330`
- **Issue:** `/* XXX: we need to clean up all this recursive walking code. */`
- **Effort:** High

### 11. Layout Parsing Refactor
- **File:** `src/load_layout.c:17`
- **Issue:** `/* TODO: refactor the whole parsing thing */`
- **Effort:** High

---

## Code Cleanup TODOs

### 12. Workaround to Remove
- **File:** `src/x.c:1253`
- **Issue:** `/* TODO: Remove once #1185 has been fixed */`
- **Action:** Check if GitHub issue #1185 is resolved, then remove workaround

### 13. Swallowing Container Logic
- **File:** `src/con.c:522`
- **Issue:** `/* TODO: if this is a swallowing container, we need to check its max_clients */`

### 14. Tree Walking Method
- **File:** `src/tree.c:459`
- **Issue:** `/* TODO: a nicer method to walk all nodes would be good, maybe? */`

### 15. Floating Close Refactor
- **File:** `src/floating.c:278`
- **Issue:** `/* TODO: refactor this with tree_close_internal() */`

### 16. Sticky Containers Edge Case
- **File:** `src/workspace.c:371`
- **Issue:** `/* XXX: what about sticky containers which contain containers? */`

---

## i3bar Specific Issues

### 17. Window Unmapping Logic
- **File:** `i3bar/src/xcb.c:1856`
- **Issue:** `/* FIXME: Maybe we rather want to unmap? */`

### 18. IPC Buffer Size
- **File:** `i3bar/src/ipc.c:366`
- **Issue:** `/* TODO: I'm not entirely sure if this buffer really has to contain more... */`

---

## i3-nagbar Issues

### 19. Button State Rendering
- **Files:**
  - `i3-nagbar/main.c:141` - `/* TODO: set a flag for the button, re-render */`
  - `i3-nagbar/main.c:208` - `/* TODO: unset flag, re-render */`

---

## i3-input Issues

### 20. Input Handling Code Port
- **File:** `i3-input/main.c:219`
- **Issue:** `// TODO: port the input handling code from i3lock once libxkbcommon ≥ 0.5.0`

### 21. Key Handling
- **File:** `i3-input/main.c:259`
- **Issue:** `/* TODO: handle all of these? */`

---

## i3-config-wizard Issues

### 22. Mapping Notify
- **File:** `i3-config-wizard/main.c:1015`
- **Issue:** `/* TODO: handle mappingnotify */`

---

## Deprecated Code to Eventually Remove

1. **`src/config_directives.c:343`** - `smart_borders` deprecated (use `hide_edge_borders` instead)
2. **`src/config_directives.c:841, 846`** - `wheel_up_cmd`/`wheel_down_cmd` deprecated (use `bindsym button4/button5`)
3. **`src/main.c:374`** - Command-line option `-l` deprecated

---

## Other TODOs in Headers/Core

### Include Files
- `include/tree.h:15` - `/* TODO: i am not sure yet how much access to the focused container should be permitted... */`
- `include/con.h:266` - `* TODO: priority`
- `include/con.h:368` - `* TODO: is there a better place for this function?`
- `include/scratchpad.h:7` - `* scratchpad.c: Scratchpad functions (TODO: more description)`

### src/con.c
- Line 969: `/* TODO: priority */`
- Line 1218: `/* TODO: when a window is assigned to a container which is already... */`
- Line 1566: `/* TODO: is there a better place for this function? */`
- Line 2239: `/* TODO: check if this container would swallow any other client... */`

### src/x.c
- Line 97: `/* TODO: better error handling? */`
- Line 130: `/* TODO: maybe create the window when rendering first?... */`
- Line 1086: `/* TODO: Should this work the same way for L_TABBED? */`

### src/render.c
- Line 422: `/* TODO: make a function for relative coords? */`

### src/tree.c
- Line 82: `/* TODO: refactor the following */`

### src/restore_layout.c
- Line 135: `// TODO: make i3font functions per-connection, at least these two for now…?`
- Line 178: `// TODO: render the watch symbol in a bigger font`

### src/commands_parser.c
- Line 180: `// TODO: make this testable`
- Line 267: `// TODO: make this testable`

### src/randr.c
- Line 856: `/* TODO: Maybe use an on_destroy callback which is implement differently... */`

### src/ipc.c
- Line 254: `// TODO: the i3ipc Python modules recognize gaps, but only inner/outer...`

### testcases/inject_randr1.5.c
- Line 255: `// XXX: sequence counter wrapping is not implemented...`
- Line 425: `/* XXX: The path to X11 sockets differs on some platforms... */`

---

## BUG Comments (Known Edge Cases)

These are defensive checks that log BUG when unexpected state is encountered:

- `src/bindings.c:128` - Invalid xkb_current_group value
- `src/x.c:744` - Invalid config.title_align value
- `src/click.c:43` - Invalid border value
- `src/con.c:2502` - Code not updated for new layout type
- `src/log.c:268` - Single log message > 4k buffer
- `src/commands.c:715, 845, 1226, 1793` - Various invalid state conditions
- `src/parser_util.c:41, 62` - Parser stack full

---

## Recommended Starting Points

### For First-Time Contributors
1. **NULL check fixes** (gaps.c:24-25, click.c) - Low effort, clear bug fix
2. **JSON error handling** (i3bar files) - Self-contained, clear FIXME
3. **strcpy → strncpy** replacements - Mechanical, improves security
4. **Check issue #1185** and remove workaround in x.c:1253 if resolved

### For Intermediate Contributors
1. Memory leak fix in i3bar/src/xcb.c:1336
2. IPC error handling improvements in i3bar/src/ipc.c
3. Dimension validation bug in src/x.c:1062-1064

### For Experienced Contributors
1. Design and implement proper command replies (src/commands.c, 28+ locations)
2. Recursive walking code refactor (src/workspace.c)
3. Layout parsing refactor (src/load_layout.c)

---

## Verification Steps

To verify any fix:
1. Build: `meson setup build && ninja -C build`
2. Run test suite: `cd testcases && ./complete-run.pl`
3. Test specific functionality manually in a nested X session
