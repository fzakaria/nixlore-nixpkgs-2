From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pycares: 4.2.2 -> 4.3.0
Date: Sun, 11 Dec 2022 19:13:51 +0000
Message-ID: <205610.c1345633588@nixpkgs.nixlore.dev>
In-Reply-To: <205610@nixpkgs.nixlore.dev>
References: <205610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205610#issuecomment-1345633588
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `aiodns` and `tornado`, py3.9 & 3.10, macos 10.15, nixos x86_64 & aarch64-linux.

Might be good to add those two to passthru.tests - only major direct users.
