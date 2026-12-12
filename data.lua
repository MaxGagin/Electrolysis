--data.lua

local electrolyzer = table.deepcopy(data.raw["item"]["chemical-plant"])
local electrolyzer_entity = table.deepcopy(data.raw["assembling-machine"]["chemical-plant"])

electrolyzer.name = "electrolyzer"
electrolyzer_entity.name = "electrolyzer"

electrolyzer.place_result = "electrolyzer"

-- create the recipe prototype from scratch
local recipe = {
  type = "recipe",
  name = "electrolyzer",
  enabled = true,
  energy_required = 5, -- time to craft in seconds (at crafting speed 1)
  ingredients = {
    {type = "item", name = "copper-plate", amount = 200},
    {type = "item", name = "steel-plate", amount = 50}
  },
  results = {{type = "item", name = "electrolyzer", amount = 1}}
}

data:extend{electrolyzer, electrolyzer_entity, recipe}
