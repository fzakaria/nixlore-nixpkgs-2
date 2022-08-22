From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NANOVNA 0.4.0 not building on NIXOS unstable 22.11pre400958.762b0033295 (Raccoon)
Date: Mon, 22 Aug 2022 11:03:50 +0000
Message-ID: <187850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187850
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
nix-channel --update
nixos-rebuild switch

### Build log
https://gist.github.com/alciono/6d410ea1a14d312becfe12e259d63bc3

### Notify maintainers

### Metadata
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.11 (Raccoon), 22.11pre400958.762b0033295`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187850
