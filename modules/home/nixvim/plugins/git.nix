{
  plugins = {
    gitsigns = {
      enable = true;
      settings = {
        base = "HEAD";
        signs = {
          add.text = "┃";
          change.text = "┃";
          delete.text = "_";
          topdelete.text = "‾";
          changedelete.text = "~";
          untracked.text = "┆";
        };
      };
    };

    fugitive.enable = true;
    lazygit.enable = true;
  };

  keymaps = [
    {
      mode = "n";
      key = "<leader>gs";
      action = "<cmd>LazyGit<CR>";
    }
  ];
}
