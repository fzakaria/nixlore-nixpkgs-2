From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Sat, 03 Jul 2021 10:48:12 +0000
Message-ID: <111616.c873387194@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-873387194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, re-tested, pushed and nudged Hydra.

I expect noone else will react anymore... anyway, I kept the changes fast-forward for now, but before merging it will be better to cancel out the commit-revert pairs and perhaps squash the version updates (so that history contains fewer of those `*.patch.gz` files).
