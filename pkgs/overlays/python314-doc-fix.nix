# Patch for NixOS/nixpkgs#607229.
#
# Python 3.14.11 added `html_search_scorer = "tools/static/search_scorer.js"`
# to Doc/conf.py — a path relative to Doc/. Sphinx 9.1+ resolves it against
# the CWD; nixpkgs' sphinx-hook does not cd into Doc/, so Sphinx opens
# "<root>/tools/static/search_scorer.js" and fails with FileNotFoundError.
#
# Replacing the line with `os.path.abspath(...)` resolves it at conf.py
# evaluation time, against the conf.py directory. --replace-fail makes the
# patch a no-op (loud no-op) once upstream fixes it.
_final: prev: {
  python314 =
    prev.python314
    // {
      doc = prev.python314.doc.overrideAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            substituteInPlace Doc/conf.py \
              --replace-fail 'html_search_scorer = "tools/static/search_scorer.js"' \
                            'html_search_scorer = os.path.abspath("tools/static/search_scorer.js")'
          '';
      });
    };
}
