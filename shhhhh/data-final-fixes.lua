local function get_startup_number(name, fallback)
  local setting = settings.startup[name]
  if setting and type(setting.value) == "number" then
    return setting.value
  end

  return fallback
end

local function scale_sound_definition(value, multiplier, visited)
  if type(value) ~= "table" then
    return
  end

  if visited[value] then
    return
  end

  visited[value] = true

  if value.filename and type(value.volume) == "number" then
    value.volume = value.volume * multiplier
  end

  for _, child in pairs(value) do
    scale_sound_definition(child, multiplier, visited)
  end
end

local function scale_robot_sounds(robot_type, robot_name, multiplier)
  local robot = data.raw[robot_type] and data.raw[robot_type][robot_name]
  if not robot then
    return
  end

  scale_sound_definition(robot, multiplier, {})
end

scale_robot_sounds(
  "logistic-robot",
  "logistic-robot",
  get_startup_number("lcbv-logistic-bot-volume", 1.0)
)

scale_robot_sounds(
  "construction-robot",
  "construction-robot",
  get_startup_number("lcbv-construction-bot-volume", 1.0)
)
