From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: cannot use `override` on packages
Date: Mon, 21 Aug 2023 14:19:31 +0000
Message-ID: <250549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250549
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q: can you do `libcublas.override { stdenv = ...; }`? Iirc this is broken on nixpkgs master and this PR rewrites the relevant part, so I wonder if it also fixes that issue

_Originally posted by @SomeoneSerge in https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1296242084_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250549
