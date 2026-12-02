local function render(z)
  if z == nil then return end
  if math.abs(z - 1.0) < 0.000001 then
    barWidget.setVisible(false)
    return
  end

  local container = barWidget.isVertical() and ui.column or ui.row
  barWidget.render(container({ gap = 6, align = "center" }, {
    ui.label({ text = string.format("%d%%", math.floor(z * 100)) }),
    ui.glyph({ name = "zoom-in", size = 14 }),
  }))

  barWidget.setVisible(true)
end

function onClick()
  noctalia.runAsync("driftwm msg zoom 1.0")
end

barWidget.setVisible(false)

noctalia.runStream("driftwm msg --json subscribe", function(line)
  local msg = noctalia.json.decode(line)
  if msg and msg.State then
    render(msg.State.zoom)
  end
end)
