From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: wrap so it can find system libraries
Date: Sun, 24 Sep 2023 23:49:18 +0000
Message-ID: <257158.c1732701391@nixpkgs.nixlore.dev>
In-Reply-To: <257158@nixpkgs.nixlore.dev>
References: <257158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257158#issuecomment-1732701391
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `useMoldLinker` `stdenv` adapter to use mold https://github.com/NixOS/nixpkgs/commit/299a7bd35e552fe6e444096658d7e9ebafb038af
