From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia_x11_vulkan_beta: 470.62.13 -> 515.49.14
Date: Wed, 24 Aug 2022 19:35:23 +0000
Message-ID: <188191.c1226160534@nixpkgs.nixlore.dev>
In-Reply-To: <188191@nixpkgs.nixlore.dev>
References: <188191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188191#issuecomment-1226160534
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm attempting some fix for 5.4 (https://github.com/NixOS/nixpkgs/pull/188216) instead of marking it as broken, I'll do the same for the 5.10 that started showing as broken now, and the ones that appears for @superherointj.

UPDATE: 5_10, 5_18, and libre seems to build fine when calling it through `nix-build`.
