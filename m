From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.certbot: 1.21.0 -> 1.22.0
Date: Thu, 09 Dec 2021 06:16:29 +0000
Message-ID: <149681.r827239811@nixpkgs.nixlore.dev>
In-Reply-To: <149681@nixpkgs.nixlore.dev>
References: <149681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149681#pullrequestreview-827239811
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/149681

1 package failed to build:
home-assistant

16 packages built:
certbot certbot-full python38Packages.acme python38Packages.certbot python38Packages.certbot-dns-cloudflare python38Packages.certbot-dns-google python38Packages.certbot-dns-rfc2136 python38Packages.certbot-dns-route53 python38Packages.hass-nabucasa python39Packages.acme python39Packages.certbot-dns-cloudflare python39Packages.certbot-dns-google python39Packages.certbot-dns-rfc2136 python39Packages.certbot-dns-route53 python39Packages.hass-nabucasa simp_le
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
