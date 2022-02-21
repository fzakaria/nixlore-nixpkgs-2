From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitUpdater: init
Date: Mon, 21 Feb 2022 18:14:23 +0000
Message-ID: <161144.c1047130038@nixpkgs.nixlore.dev>
In-Reply-To: <161144@nixpkgs.nixlore.dev>
References: <161144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161144#issuecomment-1047130038
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am fine with this as is for now.

By the way, for the committing, you might want to use the experimental `supportedFeatures` option:

https://github.com/NixOS/nixpkgs/commit/c1b05442ffd6cf3cf529cad469bebe8169b156e9

I am adding support for modifying the commit message in https://github.com/NixOS/nixpkgs/pull/161260.
