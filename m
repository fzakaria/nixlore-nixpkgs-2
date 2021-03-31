From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fava broken in master
Date: Wed, 31 Mar 2021 21:02:35 +0000
Message-ID: <118170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118170
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

fava does not build on master since the merge of staging-next in 9b9e9cff00b07d680f02d5541756c93735f5074d: https://hydra.nixos.org/build/140512538/nixlog/1

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -f ~/code/nixpkgs -iA fava

**Notify maintainers**
hi @matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118170
