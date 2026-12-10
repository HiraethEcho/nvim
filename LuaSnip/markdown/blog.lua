local get_visual = function(args, parent)
  if #parent.snippet.env.SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.SELECT_RAW))
  else -- If SELECT_RAW is empty, return a blank insert node
    return sn(nil, i(1))
  end
end
local function gen_calendar()
  local t = os.date("*t")
  local y, m = t.year, t.month
  local days = os.date("*t", os.time({ year = y, month = m + 1, day = 0 })).day
  local first = os.date("*t", os.time({ year = y, month = m, day = 1 }))
  local offset = (first.wday - 2) % 7
  local iso_ref = tonumber(os.date("%V", os.time({ year = y, month = m, day = 1 - offset })))
  local lines, d = {}, 1
  while d <= days do
    local cells = {}
    for col = 0, 6 do
      if (d == 1 and col < offset) or d > days then
        table.insert(cells, "   ")
      else
        table.insert(cells, string.format("%-3d", d))
        d = d + 1
      end
    end
    table.insert(lines, string.format("| %-4d | %s |", iso_ref, table.concat(cells, " | ")))
    iso_ref = iso_ref + 1
  end
  return lines
end
local snip = {
  s(
    { trig = "memexbak", name = "memex front meta", desc = "title, date, tag" },
    fmta(
      [[
    ---
    title: <title>
    summary: <summary>
    date:
    created: <date><tag><category><topic><series><genre><status><draft>
    ---

    # <head>
    ]],
      {
        title = i(1),
        summary = i(2),
        date = p(os.date, "%Y-%m-%d"),
        tag = c(3, { t({ "", "tags: " }), t("") }),
        category = c(4, { t({ "", "category: " }), t("") }),
        topic = c(5, { t({ "", "topic: " }), t("") }),
        series = c(6, { t({ "", "series: " }), t("") }),
        genre = c(7, { t({ "", "genres: " }), t("") }),
        status = c(8, {
          sn(1, { t({ "", "status: " }), c(1, { t("idea"), t("outline") }) }),
          sn(1, t("")),
        }),
        draft = c(9, { t({ "", "draft: true" }), t("") }),
        head = rep(1),
      }
    )
  ),
  s(
    { trig = "memex", name = "memex front meta", desc = "title, date, tag" },
    fmta(
      [[
    ---
    title: <title>
    date: <date>
    summary: <summary>
    tags: <tag>
    categories: <category>
    topics: <topic>
    series: <series>
    genres: <genre>
    draft: true
    status: <status>
    ---

    # <head>
    ]],
      {
        title = i(1),
        date = p(os.date, "%Y-%m-%d"),
        summary = i(2),
        tag = i(3),
        category = i(4),
        topic = i(5),
        series = i(6),
        genre = i(7),
        -- draft = c(7, { t({ "", "draft: true" }), t("") }),
        status = i(8),
        head = rep(1),
      }
    )
  ),
  s(
    { trig = "meta", name = "meta data", desc = "title, date, tag" },
    fmta(
      [[
    ---
    title: <title>
    date: <date>
    tags:<tag>
    <other>
    ---

    # <head>
    ]],
      {
        title = i(1),
        tag = i(2),
        date = p(os.date, "%Y-%m-%d"),
        other = c(3, {
          fmta(
            [[
              published : false
              excerpt: <>
              ]],
            { i(1) }
          ),
          fmta(
            [[
              draft: true
              password: <>
              summary: <>
              categories: <>
              ]],
            { i(1), i(2), i(3) }
          ),
          t("status: draft"),
          t(""),
        }),
        head = rep(1),
      }
    )
  ),
  s(
    { trig = "monthlog", name = "monthly diary log", desc = "monthly diary with calendar table" },
    fmta(
      [[
    ---
    title: <title>
    date: <date>
    summary: 流水账
    tags:
      - monthlog
    categories: log
    topics:
    series:
    draft: true

    ---

    # <head>

    | Week | Mo  | Tu  | We  | Th  | Fr  | Sa  | Su  |
    | ---- | --- | --- | --- | --- | --- | --- | --- |
    <calendar>

    ## summary

    ## log

    ## plan
    ]],
      {
        title = i(1, os.date("%Y年%m月")),
        date = p(os.date, "%Y-%m-%d"),
        calendar = f(gen_calendar),
        head = rep(1),
      }
    )
  ),
}
local autosnip = {}
return snip, autosnip
