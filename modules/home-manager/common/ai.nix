{
  pkgs,
  lib,
  inputs,
  ...
}: let
  skills = {
    deslop = "${inputs.skills-cursor}/cursor-team-kit/skills/deslop";
    thermo-nuclear-code-quality-review = "${inputs.skills-cursor}/cursor-team-kit/skills/thermo-nuclear-code-quality-review";
    grill-me = "${inputs.skills-mattpocock}/skills/productivity/grill-me";
  };

  linkSkills = dir:
    lib.mapAttrs' (name: src: lib.nameValuePair "${dir}/${name}" {source = src;}) skills;
in {
  home.packages = with pkgs; [
    unstable.claude-code # og ai agents
    unstable.codex # og? ai agents
    unstable.opencode # free ai agents
  ];

  home.file = linkSkills ".claude/skills" // linkSkills ".agents/skills";
}
