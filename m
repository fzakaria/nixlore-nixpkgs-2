From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KeepassXC failed to build on Darwin
Date: Sat, 05 Sep 2020 06:30:16 +0000
Message-ID: <97194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97194
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tried both nixpkgs-unstable and nixpkgs-20.03-darwin, both failed with "Segment fault: 11"

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-20.09pre241765.7bc3a08d3a4"`
 - channels(mlatus): `"home-manager, nixpkgs-20.09pre241765.7bc3a08d3a4"`
 - nixpkgs: `/Users/mlatus/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97194
