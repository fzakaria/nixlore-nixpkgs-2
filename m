From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 1.14.0 -> 1.15.0
Date: Thu, 06 May 2021 02:43:54 +0000
Message-ID: <121872.c833183884@nixpkgs.nixlore.dev>
In-Reply-To: <121872@nixpkgs.nixlore.dev>
References: <121872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121872#issuecomment-833183884
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121872` at 5ace3b93 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  13 packages built successfully:

- certbot (python38Packages.certbot)
- python38Packages.acme
- python38Packages.certbot-dns-cloudflare
- python38Packages.certbot-dns-rfc2136
- python38Packages.certbot-dns-route53
- python38Packages.hass-nabucasa
- python39Packages.acme
- python39Packages.certbot
- python39Packages.certbot-dns-cloudflare
- python39Packages.certbot-dns-rfc2136
- python39Packages.certbot-dns-route53
- python39Packages.hass-nabucasa
- simp_le

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121872` at 5ace3b93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  14 packages built successfully:

- certbot (python38Packages.certbot)
- certbot-full
- python38Packages.acme
- python38Packages.certbot-dns-cloudflare
- python38Packages.certbot-dns-rfc2136
- python38Packages.certbot-dns-route53
- python38Packages.hass-nabucasa
- python39Packages.acme
- python39Packages.certbot
- python39Packages.certbot-dns-cloudflare
- python39Packages.certbot-dns-rfc2136
- python39Packages.certbot-dns-route53
- python39Packages.hass-nabucasa
- simp_le

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
