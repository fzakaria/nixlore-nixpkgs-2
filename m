From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PR Action builds Nix from scratch
Date: Wed, 09 Mar 2022 15:49:10 +0000
Message-ID: <163467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163467
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

For some reason, the PR eval action [builds Nix](https://github.com/NixOS/nixpkgs/runs/5482619456?check_suite_focus=true#step:4:6980) on a [trivial PR](https://github.com/NixOS/nixpkgs/pull/163465/files). That is rather obviously a big waste of CPU time and energy.

### Notify maintainers

@Mic92 @zowoq
```
# GitHub actions
/.github/workflows @NixOS/Security @Mic92 @zowoq
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163467
