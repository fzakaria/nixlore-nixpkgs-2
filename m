From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pkgsMusl.ocamlPackages.ocaml: Disable pie hardening on musl
Date: Wed, 26 May 2021 13:54:09 +0000
Message-ID: <124498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124498
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken since 4e9dc46d, and fixes #124476

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124498
base-commit: 4ffe91a29d5713c3d4b1f6faf1afe56431ee66c5
