--- @since 26.9.1
--- @sync entry

local state = {
  header = false,
  status = false,
}

local original = {
  root_layout = Root.layout,
  header_redraw = Header.redraw,
  status_redraw = Status.redraw,
}

local function apply_state()
  if state.header then
    Header.redraw = function()
      return {}
    end
  else
    Header.redraw = original.header_redraw
  end

  if state.status then
    Status.redraw = function()
      return {}
    end
  else
    Status.redraw = original.status_redraw
  end

  Root.layout = function(self)
    local header_h = state.header and 0 or 1
    local status_h = state.status and 0 or 1
    local tabs_h = Tabs.height()

    self._chunks = ui.Layout()
      :direction(ui.Layout.VERTICAL)
      :constraints({
        ui.Constraint.Length(header_h),
        ui.Constraint.Length(tabs_h),
        ui.Constraint.Fill(1),
        ui.Constraint.Length(status_h),
      })
      :split(self._area)
  end
end

local function setup(_, opts)
  if opts then
    if opts.header ~= nil then
      state.header = opts.header
    end
    if opts.status ~= nil then
      state.status = opts.status
    end
  end
  apply_state()
end

local function entry(_, job)
  local target = "all"
  if type(job) == "table" then
    if job.args and job.args[1] then
      target = job.args[1]
    elseif job[1] then
      target = job[1]
    end
  end

  if target == "all" then
    local next_val = not (state.header or state.status)
    state.header = next_val
    state.status = next_val
  elseif state[target] ~= nil then
    state[target] = not state[target]
  end

  apply_state()
  ya.emit("app:resize", {})
end

return {
  setup = setup,
  entry = entry,
}
