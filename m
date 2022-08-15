From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_7: reinit at 2.7.0
Date: Mon, 15 Aug 2022 13:58:42 +0000
Message-ID: <186798.c1215045391@nixpkgs.nixlore.dev>
In-Reply-To: <186798@nixpkgs.nixlore.dev>
References: <186798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186798#issuecomment-1215045391
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lets keep more old versions of nix?
before #181180 we had 2.4 + 2.5 + 2.6 + 2.7

generally, these are useful for ...

* debugging of regressions
* nostalgia ; )

nixpkgs has "as few versions as possible" of each packagae for easier maintenance + caching
but nix could be an exception
