From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python3 fails to build with musl
Date: Mon, 26 Jul 2021 08:44:05 +0000
Message-ID: <131557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131557
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pkgsMusl.python3` fails to build: <https://hydra.nixos.org/build/148241699>

### Notify maintainers

cc @FRidh

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgsMusl.python3, pkgsMusl.python39, pkgsMusl.python38
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131557
