local electrolyzer = table.deepcopy(data.raw["item"]["chemical-plant"])
local electrolyzer_entity = table.deepcopy(data.raw["assembling-machine"]["chemical-plant"])

electrolyzer.name = "electrolyzer"
electrolyzer_entity.name = "electrolyzer"

electrolyzer.place_result = "electrolyzer"

local recipe = {
  type = "recipe",
  name = "electrolyzer",
  enabled = true,
  energy_required = 5,
  ingredients = {
    {type = "item", name = "advanced-circuit", amount = 5},
    {type = "item", name = "pipe", amount = 5},
    {type = "item", name = "steel-plate", amount = 7},
    {type = "item", name = "copper-plate", amount = 2}
  },
  results = {{type = "item", name = "electrolyzer", amount = 1}}
}

data:extend{electrolyzer, electrolyzer_entity, recipe}
