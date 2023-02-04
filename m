From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: propagate dependencies
Date: Sat, 04 Feb 2023 22:40:02 +0000
Message-ID: <214417.c1416866037@nixpkgs.nixlore.dev>
In-Reply-To: <214417@nixpkgs.nixlore.dev>
References: <214417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214417#issuecomment-1416866037
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #214626 to track this while I slowly bisect through the staging swamp. It seems to totally wreck nix-shells :sob:
