From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ethminer-free no longer works with rocm
Date: Fri, 24 Dec 2021 10:08:52 +0000
Message-ID: <151994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151994
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Caused by https://github.com/NixOS/nixpkgs/pull/150767

Not sure whether this is an upstream issue or ours.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p ethminer-free --command 'ethminer --list-devices'`

### Notify maintainers

@Flakebi

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151994
