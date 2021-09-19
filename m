From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops doesn't build
Date: Sun, 19 Sep 2021 21:49:54 +0000
Message-ID: <138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138584
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

nixops doesn't build.

### Steps To Reproduce
`nix-build -A nixops`

```
error: brotlicffi-1.0.9.2 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```

### Notify maintainers

@adisbladis @AmineChikhaoui @edolstra @rob @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138584
