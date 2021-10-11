From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error_with_installing_ventoy-bin_=EF=BC=81?=
Date: Mon, 11 Oct 2021 14:16:07 +0000
Message-ID: <141158.c940072895@nixpkgs.nixlore.dev>
In-Reply-To: <141158@nixpkgs.nixlore.dev>
References: <141158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141158#issuecomment-940072895
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i cannot repro `nix-build '<nixos>' -A ventoy-bin --check`

nix-build '<nixos>' -A ventoy-bin --check
this derivation will be built:
  /nix/store/ifjkfd8kmp19g6gfvy6s0favkpai3njg-ventoy-bin-1.0.51.drv
error: some outputs of '/nix/store/ifjkfd8kmp19g6gfvy6s0favkpai3njg-ventoy-bin-1.0.51.drv' are not valid, so checking is not possible
