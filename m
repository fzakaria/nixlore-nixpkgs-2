From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] GHA: add basic eval checks
Date: Tue, 06 Jul 2021 11:06:52 +0000
Message-ID: <129427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until [ofborg supports aarch64-darwin](https://github.com/NixOS/ofborg/issues/569) we can just run the tarball checks on GHA to make sure evaluation errors don't slip by.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129427
base-commit: 4c0834929cafb7478a5e82616d484578a80a3e41
