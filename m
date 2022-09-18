From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.armv7l-hf-multiplatform.ubootClearfog: fix build
Date: Sun, 18 Sep 2022 13:17:07 +0000
Message-ID: <191798.r1111541877@nixpkgs.nixlore.dev>
In-Reply-To: <191798@nixpkgs.nixlore.dev>
References: <191798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191798#pullrequestreview-1111541877
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This should also enable use of menuconfig in an unmodified u-boot nix-shell, so I'm quite in favour of this approach. I won't merge it immediately to leave some time for people to disagree though.

Reviewed-by: lheckemann <lheckemann@users.noreply.github.com>
