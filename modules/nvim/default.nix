{ pkgs, pkgsUnstable, ... }:
{
  home.packages = [
    pkgs.vim-startuptime
  ];

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    package = pkgsUnstable.neovim-unwrapped;

    extraPackages = with pkgs; [
      lua-language-server
      nixd
    ];

    plugins = with pkgsUnstable.vimPlugins; [
      # LSP server configs
      nvim-lspconfig

      # fuzzy finder
      telescope-nvim
      plenary-nvim
      telescope-fzf-native-nvim

      # Git signs / hunk navigation
      gitsigns-nvim

      # VSCode-style diff / change review (depends on nui-nvim)
      codediff-nvim

      # Git status / commit / push / pull
      neogit

      (nvim-treesitter.withPlugins (p: [
        p.rust
        p.toml
        p.nix
        p.lua
        p.vim
        p.vimdoc
      ]))

      # File explorer
      neo-tree-nvim
      nui-nvim
      nvim-web-devicons

      # buffer/tab
      bufferline-nvim
      mini-bufremove

      # statusline
      lualine-nvim

      # terminal
      toggleterm-nvim

      # keymap support
      which-key-nvim

      # completion
      blink-cmp

      # pair util
      nvim-autopairs
      nvim-surround

      # color schema
      nightfox-nvim
    ];
  };
  xdg.configFile."nvim".source = ./config;
}
