From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: 2.7.0 -> 2.8.0
Date: Thu, 01 Jun 2023 11:21:03 +0000
Message-ID: <233994.c1571864629@nixpkgs.nixlore.dev>
In-Reply-To: <233994@nixpkgs.nixlore.dev>
References: <233994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233994#issuecomment-1571864629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As described in the links above, the `rec` construct is also an anti-pattern, which I intentionally avoided while writing the definition.

The nix.dev link only applies to libraries and big expressions which is not the case. Using rec in mkDerivation is not persay an anti pattern.
