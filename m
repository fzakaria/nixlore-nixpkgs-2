From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oh-my-posh is missing the theme files
Date: Sat, 10 Sep 2022 19:15:07 +0000
Message-ID: <190711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190711
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `oh-my-posh` package is missing the theme files that are provided by the source.

### Expected behavior
The theme files should be included in the nix store. As an example of how to do it, look at the `postInstall` from https://github.com/NixOS/nixpkgs/pull/170641.

### Notify maintainers
@lucperkins

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190711
