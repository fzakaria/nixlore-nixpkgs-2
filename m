From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Wed, 26 Jan 2022 13:52:22 +0000
Message-ID: <156663.c1022216948@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1022216948
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the 6-week release schedule makes it a lot less important to have a `nix-unstable` in Nixpkgs.

Not sure what the relevance of URL literals is. They've not been removed from the Nix language so it's fine to use them in your flakes.
