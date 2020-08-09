From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: 5.30.3 -> 5.32.0
Date: Sun, 09 Aug 2020 18:37:18 +0000
Message-ID: <95012.c671086523@nixpkgs.nixlore.dev>
In-Reply-To: <95012@nixpkgs.nixlore.dev>
References: <95012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95012#issuecomment-671086523
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build perl530
@GrahamcOfBorg build perl
@GrahamcOfBorg build perldevel
@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perl530
@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perl
@GrahamcOfBorg build pkgsCross.aarch64-multiplatform.perldevel
@GrahamcOfBorg build pkgsMusl.perl530
@GrahamcOfBorg build pkgsMusl.perl
@GrahamcOfBorg build pkgsMusl.perldevel
@GrahamcOfBorg build pkgsi686Linux.perl530
@GrahamcOfBorg build pkgsi686Linux.perl
@GrahamcOfBorg build pkgsi686Linux.perldevel

PS: I'm unable to trigger Darwin builds
