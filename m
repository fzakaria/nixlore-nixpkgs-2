From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmuxPlugins.tmux-fzf: Outdated and Broken
Date: Fri, 04 Feb 2022 21:36:03 +0000
Message-ID: <158162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158162
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Checklist

+ [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
+ [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

### Project name

`nix search` name: `tmuxPlugins.tmux-fzf`

current version:
+ name: `unstable-2020-12-07`
+ rev: `5efeb91086040a3becf5372fb38258acd0579954`

desired version:
+ name: `unstable-2021-10-20`
+ rev: `1801dd525b39154745ea668fb6916035023949e3`

### Notify maintainers

maintainers: @KyleOndy 

### Note for maintainers

+ The current version is broken, it simply does not work. [This error](https://github.com/sainnhe/tmux-fzf/issues/49) happens. And as mentioned in the link, the new version solves that. I tried it out and it's true.
+ Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158162
