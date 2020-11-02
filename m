From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407) #101214
Date: Mon, 02 Nov 2020 17:33:52 +0000
Message-ID: <102477.c720618031@nixpkgs.nixlore.dev>
In-Reply-To: <102477@nixpkgs.nixlore.dev>
References: <102477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102477#issuecomment-720618031
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stripping the docs and profiling from the bootstrapping compiler may work. https://github.com/NixOS/nixpkgs/pull/102504

The eventual compiler fits well within the limits.
