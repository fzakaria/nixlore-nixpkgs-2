From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.xmlsec: 1.3.11 -> 1.3.12
Date: Wed, 15 Sep 2021 07:07:34 +0000
Message-ID: <137863.c919757500@nixpkgs.nixlore.dev>
In-Reply-To: <137863@nixpkgs.nixlore.dev>
References: <137863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137863#issuecomment-919757500
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137863` at f3aeba71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant <https://gist.github.com/9f78b668004049120e99316a17fa7035>
- powerdns-admin <https://gist.github.com/b0f25c162445ecb798e0be450b05c190>

  11 packages built successfully:

- lexicon
- python38Packages.python3-saml
- python38Packages.sunpy
- python38Packages.total-connect-client
- python38Packages.xmlsec
- python38Packages.zeep
- python39Packages.python3-saml
- python39Packages.sunpy
- python39Packages.total-connect-client
- python39Packages.xmlsec
- python39Packages.zeep

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
