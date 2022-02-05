From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: Add pyzmq as dependency to gr-zeromq
Date: Sat, 05 Feb 2022 23:17:25 +0000
Message-ID: <158070.c1030712942@nixpkgs.nixlore.dev>
In-Reply-To: <158070@nixpkgs.nixlore.dev>
References: <158070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158070#issuecomment-1030712942
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...also an explicit, mandatory dependency of the condaforge package: https://github.com/conda-forge/gnuradio-feedstock/blob/e3104cd7ae56f6aa4c6e99ef60b49c31c3328724/recipe/meta.yaml#L496 (thanks to its maintainer, @ryanvolz, for pointing this out).
