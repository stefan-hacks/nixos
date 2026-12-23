# Navigation, editing and utility plugins.
{lib, ...}: {
  programs.nvf.settings.vim = {
    autopairs.nvim-autopairs.enable = true;
    telescope.enable = true;
    filetree.neo-tree.enable = true;
    binds = {
      whichKey.enable = true;
      cheatsheet.enable = true;
    };
    projects.project-nvim.enable = true;
    terminal = {
      toggleterm.enable = true;
      toggleterm.lazygit.enable = true;
    };
    utility = {
      icon-picker.enable = true;
      surround.enable = true;
      leetcode-nvim.enable = true;
      smart-splits.enable = true;
      undotree.enable = true;
      nvim-biscuits.enable = true;
      grug-far-nvim.enable = true;
      motion = {
        hop.enable = true;
        leap.enable = true;
      };
      images = {
        image-nvim.enable = true;
        img-clip.enable = true;
      };
    };
    notes.todo-comments.enable = true;
    comments.comment-nvim.enable = true;
  };
}
