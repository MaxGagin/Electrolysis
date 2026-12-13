local electrolyzer = table.deepcopy(data.raw["item"]["chemical-plant"])
local electrolyzer_entity = table.deepcopy(data.raw["assembling-machine"]["chemical-plant"])
local oxygen = table.deepcopy(data.raw["fluid"]["petroleum-gas"])

electrolyzer.name = "electrolyzer"
electrolyzer_entity.name = "electrolyzer"

electrolyzer.place_result = "electrolyzer"

oxygen.name = "oxygen"

local electrolyzer_rc = {
  type = "recipe-category",
  name = "electrolyzer-rc"
}

electrolyzer_entity.crafting_categories = {"electrolyzer-rc"}

local electrolysis_recipe = {
  type = "recipe",
  name = "electrolysis-r",
  subgroup = "fluid-recipes",
  categories = {"electrolyzer-rc"},
  energy_required = 8,
  ingredients = {{type = "fluid", name = "water", amount = 500}},
  results = {
    {type = "fluid", name = "oxygen", amount = 150}
  }
}

local electrolyzer_recipe = {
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

data:extend{electrolyzer, electrolyzer_entity, electrolyzer_recipe, electrolyzer_rc, oxygen, electrolysis_recipe}
