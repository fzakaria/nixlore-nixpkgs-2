From: "ovlach" <ovlach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OrcaSlicer
Date: Tue, 25 Jul 2023 20:24:26 +0000
Message-ID: <239390.c1650504197@nixpkgs.nixlore.dev>
In-Reply-To: <239390@nixpkgs.nixlore.dev>
References: <239390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239390#issuecomment-1650504197
X-GitHub-Login: ovlach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Wulfsta Hi, i try update nixpkgs defined in flake.lock
cannot find -lcereal - on gentoo site which you mention at cereal upgrade commit was link to prusa slicer commit. I applied patch and now works.
there is also some new issue with some ambigous calls -- also fixed.

if you plan on adding this in a future PR feel free to ping me for review. - yes of course, but i will wait until #206495 will be merged.
