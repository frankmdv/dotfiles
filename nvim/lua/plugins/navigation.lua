local function move(direction)
  return function()
    require("smart-splits")["move_cursor_" .. direction]()
  end
end

return {
  -- Navegación entre ventanas de nvim y paneles de kitty (ver kitty/navigation.conf)
  {
    "smart-splits-nvim/smart-splits.nvim",
    version = "^3.0.0",
    lazy = false, -- avisa a kitty de que nvim está activo al arrancar
    dependencies = { "smart-splits-nvim/backend-kitty" },
    keys = {
      { "<C-h>", move("left"), desc = "Ventana izquierda" },
      { "<C-j>", move("down"), desc = "Ventana abajo" },
      { "<C-k>", move("up"), desc = "Ventana arriba" },
      { "<C-l>", move("right"), desc = "Ventana derecha" },
    },
    opts = {
      move = { at_edge = "stop" },
      mux = {
        backend = "smart-splits-backend-kitty",
        warn_if_unusable = false, -- fuera de kitty funciona solo dentro de nvim
      },
    },
  },
}
