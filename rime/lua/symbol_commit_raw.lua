-- lua/symbol_commit_raw.lua
-- 输入编码过程中（composing 状态）按下任意英文标点符号时，
-- 自动将「当前输入的原始英文字母 + 该符号」直接上屏。
-- 保留 = 用于向后翻页；- 仅在已翻页（第 2 页及以后）时用于向上翻页，第 1 页时直接上屏「英文字母 + -」。

local function is_symbol(code)
  return (code >= 33 and code <= 47)
      or (code >= 58 and code <= 64)
      or (code >= 91 and code <= 96)
      or (code >= 123 and code <= 126)
end

local function is_paging(context)
  local seg = context.composition and context.composition:back()
  return seg ~= nil and seg:has_tag("paging")
end

local function processor(key_event, env)
  if key_event:release() then return 2 end
  if key_event:ctrl() or key_event:alt() or key_event:super() then return 2 end

  local context = env.engine.context
  if not context:is_composing() then return 2 end

  local code = key_event.keycode
  if not is_symbol(code) then return 2 end

  local ch = string.char(code)
  if ch == "=" then return 2 end
  if ch == "-" and is_paging(context) then return 2 end

  local input = context.input or ""
  if input == "" then return 2 end

  env.engine:commit_text(input .. ch)
  context:clear()
  return 1 -- kAccepted
end

return processor
