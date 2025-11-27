require("prototypes.plastic-bacteria")
require("prototypes.bacteria-modification")
require("prototypes.technology")

local qr_recipes = data.raw["mod-data"]["qr-recipes"]

local recipes = {}

--Biochamber Recipes
if settings.startup["quality-remastered-space-age-plastic-bateria"].value then
  recipes["qr-plastic-bacteria"] = {
    ingredients = {
      {type = "item", name = "qr-plastic-bacteria", amount = 6},
      {type = "item", name = "bioflux", amount = 2},
    },
    energy_required = 4,
    resultAmount = 3,
    subgroup = "qr-nauvis",
    unlock_by_technology = "qr-quality-gleba",
  }
end
recipes["jellynut-processing"] = {
  ingredients = {
    {type = "item", name = "ice", amount = 3},
    {type = "item", name = "bioflux", amount = 4},
    {type = "fluid", name = "lubricant", amount = 40},
  },
  energy_required = 2.5,
  resultAmount = 2,
  subgroup = "qr-gleba",
  unlock_by_technology = "qr-quality-gleba",
  output_override = "jelly",
}
recipes["yumako-processing"] = {
  ingredients = {
    {type = "item", name = "yumako-mash", amount = 16},
    {type = "item", name = "jelly", amount = 10},
    {type = "item", name = "holmium-ore", amount = 1},
  },
  energy_required = 12,
  resultAmount = 6,
  unlock_by_technology = "qr-quality-gleba",
  subgroup = "qr-gleba",
  output_override = "yumako-mash",
}
recipes["fish-breeding"] = {
  ingredients = {
    {type = "item", name = "raw-fish", amount = 2},
    {type = "item", name = "bioflux", amount = 1},
    {type = "fluid", name = "water", amount = 20}
  },
  energy_required = 2.5,
  resultAmount = 1,
  unlock_by_technology = "qr-quality-gleba",
}
recipes["wood-processing"] = {
  ingredients = {
    {type = "item", name = "wood", amount = 3},
    {type = "item", name = "raw-fish", amount = 1},
    {type = "fluid", name = "water", amount = 20},
  },
  energy_required = 4,
  resultAmount = 1,
  unlock_by_technology = "qr-quality-gleba",
  subgroup = "qr-nauvis",
  output_override = "wood",
}
-- Foundry Recipes
recipes["calcite"] = {
  ingredients = {
    {type = "item", name = "coal", amount = 2},
    {type = "item", name = "iron-plate", amount = 3},
    {type = "fluid", name = "lava", amount = 60},
  },
  energy_required = 4,
  resultAmount = 2,
  unlock_by_technology = "qr-quality-vulcanus",
  subgroup = "qr-vulcanus",
  output_override = "calcite",
  category = "metallurgy",
}
recipes["casting-iron"] = {
  ingredients = {
    {type = "item", name = "iron-plate", amount = 36},
    {type = "item", name = "engine-unit", amount = 2},
    {type = "item", name = "calcite", amount = 1},
    {type = "fluid", name = "sulfuric-acid", amount = 50},
  },
  energy_required = 12,
  resultAmount = 15,
  unlock_by_technology = "qr-quality-vulcanus",
  subgroup = "qr-vulcanus",
  byproducts = {
    {type = "fluid", name = "molten-iron", amount = 20},
  },
}
recipes["biter-egg"] = {
  ingredients = {
    {type = "item", name = "biter-egg", amount = 8},
    {type = "item", name = "coal", amount = 1},
    {type = "fluid", name = "molten-iron", amount = 60},
  },
  energy_required = 6,
  resultAmount = 2,
  unlock_by_technology = "qr-quality-vulcanus",
  subgroup = "qr-vulcanus",
  category = "metallurgy",
}
recipes["ice"] = {
  ingredients = {
    {type = "item", name = "tungsten-plate", amount = 6},
    {type = "fluid", name = "lava", amount = 120},
    {type = "fluid", name = "water", amount = 120},
  },
  energy_required = 8,
  resultAmount = 4,
  unlock_by_technology = "qr-quality-vulcanus",
  subgroup = "qr-vulcanus",
  output_override = "ice",
  category = "metallurgy",
}
recipes["tungsten-carbide"] = {
  ingredients = {
    {type = "item", name = "tungsten-ore", amount = 12},
    {type = "item", name = "carbon", amount = 2},
    {type = "item", name = "sulfur", amount = 3},
  },
  energy_required = 10,
  resultAmount = 3,
  unlock_by_technology = "qr-quality-vulcanus",
  subgroup = "qr-vulcanus",
  category = "metallurgy",
}
recipes["uranium-ore"] = {
  ingredients = {
    {type = "item", name = "stone", amount = 80},
    {type = "item", name = "uranium-ore", amount = 12},
    {type = "item", name = "tungsten-ore", amount = 2},
  },
  energy_required = 10,
  resultAmount = 3,
  unlock_by_technology = "qr-quality-vulcanus",
  subgroup = "qr-vulcanus",
  output_override = "uranium-ore",
  category = "centrifuging",
}
-- Recycler Tech
recipes["recycler"] = {
  ingredients = {
    {type = "item", name = "steel-plate", amount = 20},
    {type = "item", name = "iron-gear-wheel", amount = 10},
    {type = "item", name = "tungsten-carbide", amount = 4},
    {type = "item", name = "processing-unit", amount = 6},
    {type = "item", name = "concrete", amount = 20},
  },
  energy_required = 5,
  resultAmount = 1,
  unlock_by_technology = "qr-quality-fulgora",
  subgroup = "qr-fulgora",
  category = "advanced-crafting",
}
recipes["supercapacitor"] = {
  ingredients = {
    {type = "item", name = "accumulator", amount = 1},
    {type = "item", name = "advanced-circuit", amount = 3},
    {type = "item", name = "superconductor", amount = 5},
    {type = "item", name = "uranium-238", amount = 2},
    {type = "fluid", name = "electrolyte", amount = 25},
  },
  energy_required = 25,
  resultAmount = 2,
  unlock_by_technology = "qr-quality-fulgora",
  subgroup = "qr-fulgora",
  category = "electronics",
}
--- Cryolab Tech
recipes["tungsten-ore"] = {
  ingredients = {
    {type = "item", name = "tungsten-carbide", amount = 5},
    {type = "item", name = "uranium-238", amount = 1},
    {type = "fluid", name = "lithium-brine", amount = 70},
    {type = "fluid", name = "fluoroketone-cold", amount = 70},
  },
  energy_required = 20,
  resultAmount = 2,
  unlock_by_technology = "qr-quality-aquilo",
  subgroup = "qr-aquilo",
  category = "metallurgy",
  output_override = "tungsten-ore",
  byproducts = {
    {type = "fluid", name = "fluoroketone-hot", amount = 70, ignored_by_productivity = 70,},
  },
}
recipes["holmium-ore"] = {
  ingredients = {
    {type = "item", name = "superconductor", amount = 2},
    {type = "item", name = "carbon", amount = 2},
    {type = "item", name = "lithium-plate", amount = 10},
    {type = "item", name = "uranium-ore", amount = 1},
    {type = "fluid", name = "ammoniacal-solution", amount = 120},
  },
  energy_required = 12,
  resultAmount = 2,
  unlock_by_technology = "qr-quality-aquilo",
  subgroup = "qr-aquilo",
  category = "cryogenics",
  output_override = "holmium-ore",
  byproducts = {
    {type = "fluid", name = "light-oil", amount = 40,},
  },
}
recipes["lithium"] = {
  ingredients = {
    {type = "item", name = "holmium-plate", amount = 2},
    {type = "fluid", name = "lithium-brine", amount = 50},
    {type = "fluid", name = "ammonia", amount = 50},
    {type = "fluid", name = "petroleum-gas", amount = 35},
  },
  energy_required = 20,
  resultAmount = 5,
  unlock_by_technology = "qr-quality-aquilo",
  subgroup = "qr-aquilo",
  category = "cryogenics",
  output_override = "lithium",
}
--- Endgame
recipes["promethium-asteroid-chunk"] = {
  ingredients = {
    {type = "item", name = "promethium-asteroid-chunk", amount = 2},
    {type = "item", name = "nuclear-fuel", amount = 2},
    {type = "item", name = "supercapacitor", amount = 1},
    {type = "item", name = "carbon-fiber", amount = 6},
    {type = "fluid", name = "fluoroketone-cold", amount = 120},
  },
  energy_required = 30,
  resultAmount = 1,
  unlock_by_technology = "qr-quality-endgame",
  subgroup = "qr-endgame",
  category = "cryogenics",
  output_override = "promethium-asteroid-chunk",
  byproducts = {
    {type = "fluid", name = "fluoroketone-hot", amount = 120, ignored_by_productivity = 120,},
  },
}

for recipeName, recipeData in pairs(recipes) do
  qr_recipes.data.recipes[recipeName] = recipeData
end

data:extend{qr_recipes}