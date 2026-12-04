<p align="center"><img src="assets/cover.png" alt="dotfiles" width="100%"></p>

# dotfiles

Mac setup: Homebrew packages, zsh config, and OBS recording setup. Agent rules and skills are in [stack](https://github.com/enesgules/stack).

    git clone https://github.com/enesgules/dotfiles ~/dotfiles && ~/dotfiles/install.sh

`install.sh` installs Homebrew if it's missing, installs everything in the `Brewfile`, links the zsh files into place, and copies the OBS setup. It's safe to re-run. If a real `~/.zshrc` or `~/.zprofile` is in the way, it's moved to `.backup` first.

- `Brewfile`: CLI tools and apps. After installing something new, run `brew bundle dump --file ~/dotfiles/Brewfile --force` to record it. Rex, the terminal, has no Homebrew cask, so install it by hand.
- `zsh/zprofile`: PATH and environment, linked as `~/.zprofile`. Agents read it too, so tools they need go here. When an installer appends a PATH line to `~/.zshrc`, move it here.
- `zsh/zshrc`: interactive zsh: prompt, history, completion, autosuggestions and syntax highlighting. Linked as `~/.zshrc`.
- `obs/`: OBS recording setup: 2560x1440 at 60 fps, mic chain Gain → EQ → Compressor → Limiter, "full cam" and "screen + cam" scenes, hotkeys Ctrl+Alt+R record, Ctrl+Alt+P pause, Ctrl+Alt+1/2 scenes. `install.sh` copies it into OBS and keeps an existing config. `obs/setup_rounded_cam.py` makes the rounded camera mask and lays out both scenes; run it with OBS closed. After a change in OBS, quit OBS and copy the files back:

      cp ~/Library/Application\ Support/obs-studio/basic/profiles/Untitled/basic.ini ~/dotfiles/obs/basic/profiles/Untitled/
      cp ~/Library/Application\ Support/obs-studio/basic/scenes/Untitled.json ~/dotfiles/obs/basic/scenes/
