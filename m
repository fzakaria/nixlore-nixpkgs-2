From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.types: Add deferredModule
Date: Tue, 14 Jun 2022 21:22:14 +0000
Message-ID: <163617.c1155724686@nixpkgs.nixlore.dev>
In-Reply-To: <163617@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617#issuecomment-1155724686
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out `deferredModule` is just what was needed there

Nice! I've already used it in [flake.parts `perSystem`](https://flake.parts/options.html#opt-perSystem), NixOps 2, and I will use it again in #176557
