From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.libredirect: build empty outputs on static stdenv
Date: Fri, 31 Dec 2021 12:39:14 +0000
Message-ID: <152452.c1003367076@nixpkgs.nixlore.dev>
In-Reply-To: <152452@nixpkgs.nixlore.dev>
References: <152452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152452#issuecomment-1003367076
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like stuff refusing to evaluate. It breaks `nix edit`.
