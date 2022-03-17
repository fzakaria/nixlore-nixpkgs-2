From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.afdko: 3.7.1 -> 3.8.0; fonttools: 4.29.0 -> 4.30.0; and related updates
Date: Thu, 17 Mar 2022 22:45:04 +0000
Message-ID: <164645.c1071713616@nixpkgs.nixlore.dev>
In-Reply-To: <164645@nixpkgs.nixlore.dev>
References: <164645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164645#issuecomment-1071713616
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Tested `cantarell-fonts` with `nix-build -A cantarell-fonts --check` just now, since it's a fixed output derivation apparently, and it seems to work fine still.
