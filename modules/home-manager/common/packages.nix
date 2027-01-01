{pkgs, ...}: {
  home.packages = with pkgs; [
    # --- cli ---
    duf # storage checker
    autossh # run ssh tunnels
    zip # zip zip files
    unzip # unzip zip files
    jq # parse json
    dua # disk usage analyzer
    unstable.tetro-tui # tetris in terminal

    # --- programming languages ---
    rustup # rust tools manager
    gcc # c/c++ compiler
    nodejs # javascript
    uv # python package manager
    postgresql # sql db
    dotnet-sdk # c# tools
    octave # for matlab stuff

    # --- lsp servers, formatters, linters (for neovim) ---
    efm-langserver # formatter and linter thing for neovim
    selene # lua lint
    stylua # lua fmt
    lua-language-server # lua lsp
    alejandra # nix fmt
    nil # nix lsp
    ruff # python lint & fmt
    pyright # python lsp
    svelte-language-server # svelte lsp
    qt6.qtdeclarative # qml lsp
    prettier # markdown fmt (and others)
    marksman # markdown lsp
    sql-formatter # sql fmt
    sqls # sql lsp

    # --- ai agents ---
    unstable.claude-code # og ai agents
    unstable.antigravity-cli # og? ai agents
    unstable.codex # og? ai agents
    unstable.opencode # free ai agents

    # --- fonts ---
    nerd-fonts.comic-shanns-mono # comic sans mono
    nerd-fonts.iosevka # iosevka mono
    nerd-fonts.agave # agave mono
  ];
}
