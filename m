From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 14 Jan 2024 16:31:52 +0000
Message-ID: <224881.rc1451764262@nixpkgs.nixlore.dev>
In-Reply-To: <224881.rc1439914205@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.rc1439914205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1451764262
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,53 @@
> [...]
> +*Upstream documentation*: <https://docs.pi-hole.net/ftldns/>
> +
> +pihole-FTL is a fork of [Dnsmasq](#module-services-networking-dnsmasq),
> +providing some additional features, including an API for analysis and
> +statistics.
> +
> +This module uses the configuration [options of the Dnsmasq
> +module](#module-services-networking-dnsmasq).

Fair, my editor settings are causing this. Resolved now, since I changed the link format.
