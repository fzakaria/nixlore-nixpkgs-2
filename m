From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: add dependency
Date: Thu, 18 May 2023 11:35:16 +0000
Message-ID: <232591.c1552926969@nixpkgs.nixlore.dev>
In-Reply-To: <232591@nixpkgs.nixlore.dev>
References: <232591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232591#issuecomment-1552926969
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so, since the [preferred](https://github.com/NixOS/nixpkgs/pull/232000/files#diff-9538c800780031db3dfa7746f5a36fbbc895c60fdc896385bedd36940927427dR554-R555) solution is apparently to use `stdenv.cc.cc.libgcc`.
