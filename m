From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken srcs
Date: Tue, 17 Nov 2020 14:05:21 +0000
Message-ID: <104048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104048
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

Tracking issue for srcs that can no longer be built with `nix-build '<nixpkgs>' -A pkgnamehere.src --check`.

Having these around isn't critical but it creates dependence on cache.nixos.org and it is not certain that it will keep around all srcs it once fetched.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104048
