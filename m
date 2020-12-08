From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.acme: Disable tests
Date: Tue, 08 Dec 2020 04:35:24 +0000
Message-ID: <105890.c740369456@nixpkgs.nixlore.dev>
In-Reply-To: <105890@nixpkgs.nixlore.dev>
References: <105890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105890#issuecomment-740369456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105890` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- certbot (python38Packages.certbot)
- python37Packages.certbot
- python37Packages.certbot-dns-cloudflare
- python37Packages.certbot-dns-rfc2136
- python37Packages.certbot-dns-route53
- python37Packages.hass-nabucasa
- python38Packages.certbot-dns-cloudflare
- python38Packages.certbot-dns-rfc2136
- python38Packages.certbot-dns-route53
- python38Packages.hass-nabucasa
- python39Packages.certbot
- python39Packages.certbot-dns-cloudflare
- python39Packages.certbot-dns-rfc2136
- python39Packages.certbot-dns-route53
- python39Packages.hass-nabucasa

  3 packages built:

- python37Packages.acme
- python38Packages.acme
- python39Packages.acme
