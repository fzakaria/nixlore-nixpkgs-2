From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_sile:_0.12.5_=E2=86=92_0.13.0?=
Date: Thu, 09 Jun 2022 19:35:52 +0000
Message-ID: <177079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177079
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release, [release notes here](https://github.com/sile-typesetter/sile/releases/tag/v0.13.0).

The overall build scheme is unchanged, just 3 new Lua dependencies: loadkit, fluent, and cldr. All three have been add to nixpkgs recently in anticipation of this release, so this bump should be pretty uneventful.

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177079
base-commit: a1ab20e9a281932503e2e7be3c0cad2fe18dcd72
