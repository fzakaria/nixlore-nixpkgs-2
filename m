From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookstack: fix unquoted URLs
Date: Sat, 02 Jul 2022 08:02:09 +0000
Message-ID: <179869.c1172857292@nixpkgs.nixlore.dev>
In-Reply-To: <179869@nixpkgs.nixlore.dev>
References: <179869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179869#issuecomment-1172857292
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also verified that `nix-build nixos/release-small.nix -A nixpkgs.tarball` builds now (which it does).
