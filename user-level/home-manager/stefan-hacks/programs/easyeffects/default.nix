# EasyEffects — declarative output presets
# Home Manager writes these to:
#   $XDG_DATA_HOME/easyeffects/output/
{ ... }:

{
  services.easyeffects = {
    enable = true;

    # Loaded automatically when EasyEffects starts.
    # Change to "None" if you prefer the empty output pipeline by default.
    preset = "EQ & Expand";

    # Extra presets available in the EasyEffects GUI.
    extraPresets = {
      "None".output =
        builtins.fromJSON (builtins.readFile ./presets/None.json);

      "EQ & Expand".output =
        builtins.fromJSON (builtins.readFile (./presets + "/EQ & Expand.json"));
    };
  };
}