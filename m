From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use disallowedRequisites to check forbidden requisites
Date: Sun, 17 Jul 2022 04:31:09 +0000
Message-ID: <168590.c1186395107@nixpkgs.nixlore.dev>
In-Reply-To: <168590@nixpkgs.nixlore.dev>
References: <168590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168590#issuecomment-1186395107
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs Is this ready for merging?

Yes, this PR is ready to merge.

`nix build -f . -L stdenv` built successfully on top of 0e48ac04695271ec69706e67f3cd2b358ce5c85d (i.e. today's staging) on x86_64-linux.
