From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssb-patchwork 3.17.7 crashing when clicking on icon "Chose profile image..."
Date: Thu, 16 Jul 2020 11:50:22 +0000
Message-ID: <93246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93246
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**The bug**
ssb-patchwork crashing when clicking on icon "Chose profile image"

**To Reproduce**

1. After starting the app click on "Profile".
2. Click on "Edit Your Profile".
3. Click on icon "Chose Profile Image...".
4. The app crashes and disappears all together...

**Expected behavior**

Expecting to be able to add an Image  and keep editing the profile.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.51, NixOS, 20.09pre234242.c71518e75bf (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre234242.c71518e75bf"`
 - channels(k): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93246
