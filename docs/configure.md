# Configure

System shell configuration ships in `/etc` so image updates replace it wholesale — personal overrides belong in your home files and survive updates.

| What | Where |
|---|---|
| Env + aliases + tool init | `/etc/profile.d/defaults.sh` (+ `defaults.d/`) |
| Zsh history/plugins/keys | `/etc/zshrc.d/plugins.zsh` |
| Terminal shell | `/etc/xdg/ghostty/config` (`command = /usr/bin/zsh`) |
| Your overrides | `~/.zshrc`, `~/.bashrc` (appended below the system sourcing) |

```sh
chsh -s /usr/bin/zsh   # if your terminal still opens bash
```
