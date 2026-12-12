-- Rex configuration. Migrated from Ghostty; no Ghostty keybinds were present.

-- ── Zed식 Cmd 단축키를 Neovim에 넘기기 ─────────────────────────────────────
-- Rex에 바인딩이 없는 Cmd 키(cmd+s, cmd+b, cmd+j, cmd+shift+f …)는 원래 그대로 nvim에 간다.
-- 아래 키는 Rex 기본 단축키와 겹치므로, 포커스된 패널에서 nvim이 돌고 있을 때만 nvim에 보내고
-- 그 외(셸 등)에서는 Rex 원래 동작을 한다.

local function is_vim(ctx)
  local proc = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
  local fg = proc and proc.foreground
  if not fg then
    return false
  end
  -- `name` is not always the executable's name, so check `argv0` too
  for _, s in ipairs({ fg.name or "", (fg.argv0 or ""):match("[^/]*$") }) do
    if s:match("^n?vim") then
      return true
    end
  end
  return false
end

rex.action({
  name = "nvim_or_rex",
  title = "Send to Neovim, else run Rex action",
  run = function(ctx, args)
    if is_vim(ctx) then
      rex.client.queue("pane.send_key", { key = args.key })
    else
      rex.client.queue(args.action)
    end
  end,
})

for key, action in pairs({
  ["cmd+p"] = "pane.go_to", -- Zed: 파일 찾기
  ["shift+cmd+p"] = "client.palette.toggle", -- Zed: 커맨드 팔레트
  ["cmd+/"] = "client.sidebar.toggle", -- Zed: 주석 토글
  ["cmd+w"] = "client.close", -- Zed: 탭(버퍼) 닫기
  ["cmd+f"] = "client.find.open", -- Zed: 파일 내 검색
  ["cmd+."] = "client.sidebar.activity.toggle", -- Zed: 코드 액션
}) do
  rex.bind(key, "nvim_or_rex", { key = key, action = action })
end
