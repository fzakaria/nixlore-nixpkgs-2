From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-22.05] perlPackages.LWP: 6.49 -> 6.67, fix cross build
Date: Sat, 23 Jul 2022 11:41:24 +0000
Message-ID: <182521.c1193111657@nixpkgs.nixlore.dev>
In-Reply-To: <182521@nixpkgs.nixlore.dev>
References: <182521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182521#issuecomment-1193111657
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test switchTest
@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perlPackages.LWP
@GrahamcOfBorg build perlPackages.LWP
