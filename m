From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lapce errors with lacking either libGL or libEGL
Date: Thu, 04 Aug 2022 10:19:27 +0000
Message-ID: <185099.c1205055997@nixpkgs.nixlore.dev>
In-Reply-To: <185099@nixpkgs.nixlore.dev>
References: <185099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185099#issuecomment-1205055997
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on nixpkgs-unstable: `nix run github:nixos/nixpkgs/nixpkgs-unstable#lapce`
so this was probably fixed around https://github.com/NixOS/nixpkgs/pull/179562
