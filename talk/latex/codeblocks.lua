-- Maps Markdown fence languages to listings languages. Add your own here.
-- Anything not listed is set as plain (still styled) code.
local map = {
  python = "Python", py = "Python",
  bash = "bash", sh = "bash", shell = "bash", zsh = "bash",
  json = "json", yaml = "yaml", yml = "yaml",
  sql = "SQL", r = "R", c = "C", cpp = "C++", ["c++"] = "C++", java = "Java",
  tex = "TeX", latex = "TeX", html = "HTML", xml = "XML", matlab = "Matlab",
}

function CodeBlock(el)
  local lang = el.classes[1]
  local opt = ""
  if lang and map[lang:lower()] then
    opt = "[language=" .. map[lang:lower()] .. "]"
  end
  return pandoc.RawBlock("latex", "\\begin{CodeBox}" .. opt .. "\n" .. el.text .. "\n\\end{CodeBox}")
end

-- ::: {.eq title="Cross Entropy"} ... :::   becomes a shaded equation box with a title
local function esc(s)
  return (s:gsub("([\\%%&#_{}$])", "\\%1"))
end

function Div(el)
  if el.classes:includes("eq") then
    local title = esc(el.attributes["title"] or "")
    local out = { pandoc.RawBlock("latex", "\\begin{EqBox}{" .. title .. "}") }
        for _, b in ipairs(el.content) do
      if b.t == "BulletList" or b.t == "OrderedList" then      -- the definitions: small rounded text
        table.insert(out, pandoc.RawBlock("latex", "{\\EqText\\footnotesize"))
        table.insert(out, b)
        table.insert(out, pandoc.RawBlock("latex", "}"))
      else
        table.insert(out, b)
      end
    end
    table.insert(out, pandoc.RawBlock("latex", "\\end{EqBox}"))
    return out
  end
end