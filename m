From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dig: fix nix run usage
Date: Tue, 29 Aug 2023 08:12:27 +0000
Message-ID: <252097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252097
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix run .#dig -- nixos.org
I think it's nice, given that we have the `dig` attribute already.

_The normal PR checklist doesn't really apply here._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252097
base-commit: b83164e5fa8700ffbe9f9902868da305fb5c1be8
