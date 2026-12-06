{
  pkgs,
  lib,
  inputs,
  dotfile,
  ...
}: let
  skills = {
    deslop = "${inputs.skills-cursor}/cursor-team-kit/skills/deslop";
    thermo-nuclear-code-quality-review = "${inputs.skills-cursor}/cursor-team-kit/skills/thermo-nuclear-code-quality-review";
    grill-me = "${inputs.skills-mattpocock}/skills/productivity/grill-me";
    grilling = "${inputs.skills-mattpocock}/skills/productivity/grilling"; # grill-me delegates to it
  };

  skillFiles = dir:
    lib.mapAttrs' (name: src: lib.nameValuePair "${dir}/${name}" {source = src;}) skills;
in {
  home.packages = with pkgs; [
    unstable.claude-code # og ai agents
    unstable.codex # og? ai agents
    unstable.opencode # free ai agents
  ];

  xdg.configFile."opencode" = dotfile "opencode" // {recursive = true;};

  home.file =
    {
      ".claude/settings.json" = dotfile "claude/settings.json";
      ".codex/AGENTS.md" = dotfile "codex/AGENTS.md";
      ".codex/rules/default.rules" = dotfile "codex/rules/default.rules";
    }
    // skillFiles ".claude/skills"
    // skillFiles ".agents/skills";
}
