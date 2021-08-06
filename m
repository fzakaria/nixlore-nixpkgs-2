From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Fri, 06 Aug 2021 16:26:43 +0000
Message-ID: <132633.c894373774@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-894373774
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the issue is resolved by https://github.com/NixOS/nixpkgs/pull/132601, so if I

`nix run "github:petabyteboy/nixpkgs/feature/seshat2#element-desktop"`

I have a working search index. Weird.
