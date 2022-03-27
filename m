From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add openFirewall option
Date: Sun, 27 Mar 2022 16:41:14 +0000
Message-ID: <165310.c1079967360@nixpkgs.nixlore.dev>
In-Reply-To: <165310@nixpkgs.nixlore.dev>
References: <165310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165310#issuecomment-1079967360
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Kranzes Tailscale has some aggressive hole punching that makes it Just Work most of the time, however removing variables from the equation certainly makes things easier.

I saw you using `trustedInterfaces` before with Tailscale, is that also needed?
