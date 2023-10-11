From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rl-2311 updates
Date: Wed, 11 Oct 2023 16:07:15 +0000
Message-ID: <260467.rc1355311705@nixpkgs.nixlore.dev>
In-Reply-To: <260467.patch.3900a743e025@nixpkgs.nixlore.dev>
References: <260467@nixpkgs.nixlore.dev> <260467.patch.3900a743e025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260467#discussion_r1355311705
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -29,72 +29,100 @@
> [...]
> -## New Services {#sec-release-23.11-new-services}
> +## New Modules {#sec-release-23.11-new-modules}
> 
> -- [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone. Available as [services.mchprs](#opt-services.mchprs.enable).
> +
> 
> -- [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely. Available as [services.acme-dns](#opt-services.acme-dns.enable).
> +[hardware.infiniband.enable](#opt-hardware.infiniband.enable)

I suppose this is sorted by alphabetic order on the configuration fragment?
