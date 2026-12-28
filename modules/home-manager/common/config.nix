{
  config,
  lib,
  inputs,
  dotfile,
  ...
}: let
  skills = {
    deslop = "${inputs.skills-cursor}/cursor-team-kit/skills/deslop";
    thermo-nuclear-code-quality-review = "${inputs.skills-cursor}/cursor-team-kit/skills/thermo-nuclear-code-quality-review";
    lplan = "${inputs.skills-lucasmeijer}/skills/lplan";
  };

  skillFiles = dir:
    lib.mapAttrs' (name: src: lib.nameValuePair "${dir}/${name}" {source = src;}) skills;
in {
  # --- git ---
  xdg.configFile."git" = dotfile "git";

  # --- terminal ---
  xdg.configFile."btop" = dotfile "btop";

  # --- ai agents (claude-code, codex, opencode) ---
  xdg.configFile."opencode" = dotfile "opencode";

  home.file =
    {
      # personal fish abbrs
      "${config.programs.yurice.configDir}/custom/fish/config.fish" = dotfile "yurice/fish/config.fish";
      ".claude/settings.json" = dotfile "claude/settings.json";
      ".claude/CLAUDE.md" = dotfile "agents/AGENTS.md";
      ".codex/AGENTS.md" = dotfile "agents/AGENTS.md";
      ".codex/rules/default.rules" = dotfile "codex/rules/default.rules";
    }
    // skillFiles ".claude/skills"
    // skillFiles ".agents/skills";
}
