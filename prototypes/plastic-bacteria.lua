if settings.startup["quality-remastered-space-age-plastic-bateria"].value then
  data:extend {
    {
      type = "item",
      name = "qr-plastic-bacteria",
      hidden_from_player_crafting = true,
      icon = "__quality-remastered-sa__/graphics/icons/plastic-bacteria.png",
      pictures =
      {
        { size = 64, filename = "__quality-remastered-sa__/graphics/icons/plastic-bacteria.png",   scale = 0.5 },
        { size = 64, filename = "__quality-remastered-sa__/graphics/icons/plastic-bacteria-2.png", scale = 0.5 },
        { size = 64, filename = "__quality-remastered-sa__/graphics/icons/plastic-bacteria-3.png", scale = 0.5 },
      },
      subgroup = "qr-gleba",
      stack_size = 50,
      spoil_ticks = 600,
      spoil_result = "plastic-bar",
    },
    {
      type = "recipe",
      name = "qr-plastic-bacteria",
      category = "organic",
      subgroup = "qr-gleba",
      icon = "__quality-remastered-sa__/graphics/icons/plastic-bacteria.png",
      enabled = false,
      energy_required = 6,
      allow_productivity = true,
      allow_decomposition = false,
      reset_freshness_on_craft = true,
      main_product = "qr-plastic-bacteria",
      ingredients =
      {
        { type = "item", name = "carbon",          amount = 5 },
        { type = "item", name = "copper-bacteria", amount = 1 },
        { type = "item", name = "iron-bacteria",   amount = 1 },
      },
      results = {
        { type = "item", name = "qr-plastic-bacteria", amount = 5 },
      }
    }
  }

  local biochamber_technology = data.raw["technology"]["biochamber"]
  table.insert(biochamber_technology.effects, {
    type = "unlock-recipe",
    recipe = "qr-plastic-bacteria"
  })
  data:extend{biochamber_technology}
end
