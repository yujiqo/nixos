{
  lib,
  inputs,
  dotfile,
  ...
}: let
  skills = {
    deslop = "${inputs.skills-cursor}/cursor-team-kit/skills/deslop";
    thermo-nuclear-code-quality-review = "${inputs.skills-cursor}/cursor-team-kit/skills/thermo-nuclear-code-quality-review";
    grill-me = "${inputs.skills-mattpocock}/skills/productivity/grill-me";
    grilling = "${inputs.skills-mattpocock}/skills/productivity/grilling";
  };

  skillFiles = dir:
    lib.mapAttrs' (name: src: lib.nameValuePair "${dir}/${name}" {source = src;}) skills;
in {
  # --- git ---
  xdg.configFile."git" = dotfile "git";

  # --- ai agents (claude-code, codex, opencode) ---
  xdg.configFile."opencode" = dotfile "opencode";

  home.file =
    {
      ".claude/settings.json" = dotfile "claude/settings.json";
      ".claude/CLAUDE.md" = dotfile "agents/AGENTS.md";
      ".codex/AGENTS.md" = dotfile "agents/AGENTS.md";
      ".codex/rules/default.rules" = dotfile "codex/rules/default.rules";
    }
    // skillFiles ".claude/skills"
    // skillFiles ".agents/skills";
}
