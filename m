From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Tue, 14 Mar 2023 21:50:13 +0000
Message-ID: <220894.c1468889428@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1468889428
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those aren't rebuilds, they're new builds of the now-exposed `ocaml-ng` package sets.
> 
> This PR has drifted quite far from what I initially [suggested](https://github.com/NixOS/nixos-search/issues/635#issuecomment-1465293091) (which would only affect the search).
> I don't know if adding work to Hydra like that is acceptable, ping @vcunat for good measure.

Yes, but I think we should ask @vbgl for input first (before vcunat) [to certify the need].
