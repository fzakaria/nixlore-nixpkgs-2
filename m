From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 1.9.0 -> 1.10.1
Date: Fri, 04 Dec 2020 15:10:49 +0000
Message-ID: <105853.r545042746@nixpkgs.nixlore.dev>
In-Reply-To: <105853@nixpkgs.nixlore.dev>
References: <105853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105853#pullrequestreview-545042746
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/105853
1 package failed to build:
python39Packages.hass-nabucasa

20 packages built:
certbot certbot-full home-assistant python37Packages.acme python37Packages.certbot python37Packages.certbot-dns-cloudflare python37Packages.certbot-dns-rfc2136 python37Packages.certbot-dns-route53 python37Packages.hass-nabucasa python38Packages.acme python38Packages.certbot-dns-cloudflare python38Packages.certbot-dns-rfc2136 python38Packages.certbot-dns-route53 python38Packages.hass-nabucasa python39Packages.acme python39Packages.certbot python39Packages.certbot-dns-cloudflare python39Packages.certbot-dns-rfc2136 python39Packages.certbot-dns-route53 simp_le
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
