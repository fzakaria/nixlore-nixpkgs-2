From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 13 Sep 2023 03:54:34 +0000
Message-ID: <224881.rc1323908537@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.3329340b9c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1323908537
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,53 @@
> [...]
> +
> +See the [Dnsmasq
> +example](#module-services-networking-dnsmasq-configuration-home) for the
> +required Dnsmasq configuration. Make sure to set
> +[](#opt-services.dnsmasq.enable) to false and
> +[](#opt-services.pihole-ftl.enable) to true instead:
> +
> +```

```suggestion
```nix
```
