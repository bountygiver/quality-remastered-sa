data:extend{
  {
    type = "technology",
    name = "qr-quality-vulcanus",
    icons = {
      { icon = "__quality__/graphics/technology/quality-module-2.png", icon_size = 256, },
      {
        icon = "__space-age__/graphics/technology/vulcanus.png",
        icon_size = 256,
        scale = 0.25,
        shift = {32, 32},
        floating = true,
      },
    },
    prerequisites = { "quality-module", "foundry" },
    effects =
    {},
    research_trigger =
    {
      type = "build-entity",
      entity = "foundry"
    }
  },
  {
    type = "technology",
    name = "qr-quality-fulgora",
    icons = {
      { icon = "__quality__/graphics/technology/quality-module-2.png", icon_size = 256, },
      {
        icon = "__space-age__/graphics/technology/fulgora.png",
        icon_size = 256,
        scale = 0.25,
        shift = {32, 32},
        floating = true,
      },
    },
    prerequisites = { "quality-module", "recycling" },
    effects =
    {},
    research_trigger =
    {
      type = "build-entity",
      entity = "recycler"
    }
  },
  {
    type = "technology",
    name = "qr-quality-gleba",
    icons = {
      { icon = "__quality__/graphics/technology/quality-module-2.png", icon_size = 256, },
      {
        icon = "__space-age__/graphics/technology/gleba.png",
        icon_size = 256,
        scale = 0.25,
        shift = {32, 32},
        floating = true,
      },
    },
    prerequisites = { "quality-module", "biochamber" },
    effects =
    {},
    research_trigger =
    {
      type = "build-entity",
      entity = "biochamber"
    }
  },
  {
    type = "technology",
    name = "qr-quality-aquilo",
    icons = {
      { icon = "__quality__/graphics/technology/quality-module-2.png", icon_size = 256, },
      {
        icon = "__space-age__/graphics/technology/aquilo.png",
        icon_size = 256,
        scale = 0.25,
        shift = {32, 32},
        floating = true,
      },
    },
    prerequisites = { "qr-quality-vulcanus", "qr-quality-gleba", "qr-quality-fulgora", "cryogenic-plant" },
    effects =
    {},
    research_trigger =
    {
      type = "build-entity",
      entity = "cryogenic-plant"
    }
  },{
    type = "technology",
    name = "qr-quality-endgame",
    icons = {
      { icon = "__quality__/graphics/technology/quality-module-3.png", icon_size = 256, },
      {
        icon = "__space-age__/graphics/icons/promethium-asteroid-chunk.png",
        icon_size = 64,
        scale = 1,
        shift = {32, 32},
        floating = true,
      },
    },
    prerequisites = { "qr-quality-aquilo", "promethium-science-pack" },
    effects =
    {},
    research_trigger =
    {
      type = "craft-item",
      item = "promethium-science-pack"
    }
  },
}