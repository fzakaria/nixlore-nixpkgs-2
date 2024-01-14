From: "Dan-Theriault" <Dan-Theriault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tailscale: support nginx-auth
Date: Sun, 14 Jan 2024 23:59:13 +0000
Message-ID: <227380.c1891118061@nixpkgs.nixlore.dev>
In-Reply-To: <227380@nixpkgs.nixlore.dev>
References: <227380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227380#issuecomment-1891118061
X-GitHub-Login: Dan-Theriault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's now supported, but AFAICT only with nginx; despite the name, tailscale-nginx works with traefik and caddy as well as nginx. I use it with caddy. Happy to close this out & open tickets for caddy/traefik support, if people think this ticket should be closed.
