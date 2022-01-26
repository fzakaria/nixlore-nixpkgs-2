From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 10:26:35 +0000
Message-ID: <156663.c1022064967@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1022064967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant for the naming convention change: https://github.com/NixOS/nixpkgs/issues/17625

I wonder why the documentation even claims `foo-1-2` is it. `[a-zA-Z]-[0-9]+(-[0-9]+)+ =` shows only 8 (eight!) results. I'd almost think we've been trolled.
