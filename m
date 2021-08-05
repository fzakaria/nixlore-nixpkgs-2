From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.catt broken due to invalid dependencies
Date: Thu, 05 Aug 2021 13:27:04 +0000
Message-ID: <132784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132784
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
catt fails to build with - `ERROR: No matching distribution found for Click<8,>=7.1.2`

### Steps To Reproduce
Steps to reproduce the behavior:

1. `nix build nixpkgs#catt`

### Expected behavior

catt builds correctly

### Notify maintainers

@dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132784
