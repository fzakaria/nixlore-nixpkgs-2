From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: 0.14.7 -> 0.15.0-alpha-02
Date: Sat, 12 Mar 2022 11:09:50 +0000
Message-ID: <163815.c1065863799@nixpkgs.nixlore.dev>
In-Reply-To: <163815@nixpkgs.nixlore.dev>
References: <163815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163815#issuecomment-1065863799
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably not update the latest stable version of the PureScript package with an alpha version. If you wanted to add it then creating a another package called `purescriltDev` or something (check existing conventions for this) with the alpha version. Otherwise this looks great.
