From: "bitonic" <bitonic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica stuck on initialization
Date: Wed, 08 Sep 2021 09:01:35 +0000
Message-ID: <135068.c915052282@nixpkgs.nixlore.dev>
In-Reply-To: <135068@nixpkgs.nixlore.dev>
References: <135068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135068#issuecomment-915052282
X-GitHub-Login: bitonic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also encountering this issue. It seems that Mathematica is trying to refer to non-nix'd binaries.
