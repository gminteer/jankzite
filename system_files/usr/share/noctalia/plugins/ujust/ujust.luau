--!nonstrict

type Recipe = {
  name: string,
  desc: string,
  category: string
}

local recipes: {Recipe} = {}
local loaded = false
local loading = false
local lastQuery = ""

local function parseList(stdout: string): {Recipe}
  local parsed: {Recipe} = {}
  local category = "Bazzite"

  for line in stdout:gmatch("[^\r\n]+") do
    local group = line:match("^%s*%[([^%]]+)%]%s*$")
    if group then
      category = if group == "applications" then
        "Apps"
      else
        group:gsub("^%l", string.upper)
      continue
    end

    local name, rest = line:match("^%s+([%w_%-]+)%s*#?%s*(.*)$")
    if name then
      local _params, comment = rest:match("^(.-)%s*#%s*(.*)$")
      if not comment then
        comment = ""
      end
      comment = comment:gsub("%s*%[alias:[^%]]*%]%s*", " ")

      table.insert(parsed, {
        name = name,
        category = category,
        desc = if comment then
          comment
        else
          "ujust recipe"
      })
    end
  end
  return parsed
end

local function filterAndShow(query: string)
  local q = query:lower()
  local results = {}

  local recipe, args = query:match("^(%S+)%s+(.*)$")
  local r = if recipe then
    recipe:lower()
  else
    ""

  for _, item in ipairs(recipes) do
    local n = item.name:lower()
    local d = item.desc:lower()
    local c = item.category:lower()
    local cmdMatch = recipe and n == r

    local matched = (q == "") or
      string.find(n, q, 1, true) or
      string.find(d, q, 1, true) or
      string.find(c, q, 1, true)

    if matched then
      local score = 50
      if cmdMatch then
        score = 120
      elseif q ~= "" and n:sub(1, #q) then
        score = 100
      end
      local cmd = if cmdMatch and args then
        item.name .. " " .. args
      else
        item.name

      table.insert(results, {
        id = "run:" .. cmd,
        title = cmd,
        subtitle = item.desc,
        category = item.category,
        glyph = "terminal-2",
        score = score
      })
    end
  end

  if query ~= "" then
    table.insert(results, {
      id = "raw:" .. query,
      title = "Run: ujust " .. query,
      subtitle = "Run ujust command",
      glyph = "player-play",
      category = "Other",
      score = 10
    })
  end
  launcher.setResults(query, results)
end

local function loadRecipes()
  if loading then
    return
  end
  loading = true

  noctalia.runAsync({"ujust", "--list"}, function(result)
    loading = false
    if result.exitCode ~= 0 then
      launcher.setResults(lastQuery, {
        {
          id = "reload",
          title = "Failed to load recipes",
          subtitle = if result.stderr then result.stderr else "Click to retry",
          glyph = "alert-circle"
        }
      })
    else
      recipes = parseList(result.stdout)
      loaded = true
      filterAndShow(lastQuery)
    end
  end)
end

function onQuery(text: string)
  lastQuery = text

  if not loaded then
    launcher.setResults(text, {
      {
        id = "loading",
        title = "Loading recipes...",
        subtitle = "Reading ujust --list",
        glyph = "loader"
      }
    })
    loadRecipes()
    return
  end

  filterAndShow(text)
end

function onActivate(id: string)
  if id == "reload" then
    loaded = false
    loadRecipes()
    return
  end

  local cmd = string.match(id, "^run:(.+)$") or string.match(id, "^raw:(.+)$")
  if not cmd then
    return
  end
  local exec = string.format(
    "ujust %s; echo ''; read -rp 'Press Enter to close...'",
    cmd
  )
  noctalia.runAsync({
    "kitty",
    "--class=ujust-runner",
    "-o", "initial_window_width=90",
    "-o", "initial_window_height=30",
    "sh", "-c", exec})
end
