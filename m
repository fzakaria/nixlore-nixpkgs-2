From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdivsufsort: fix cross-compilation
Date: Tue, 01 Aug 2023 17:22:25 +0000
Message-ID: <246588.c1660776957@nixpkgs.nixlore.dev>
In-Reply-To: <246588@nixpkgs.nixlore.dev>
References: <246588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246588#issuecomment-1660776957
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi This software only includes a CMakeLists.txt, so no autotools or Makefile support upstream. I only made the cmake dependency explicit.
