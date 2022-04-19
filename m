From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Tue, 19 Apr 2022 14:07:57 +0000
Message-ID: <168510.rc853121978@nixpkgs.nixlore.dev>
In-Reply-To: <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r853121978
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -105,6 +105,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [headscale](https://github.com/juanfont/headscale), an Open Source implementation of the [Tailscale](https://tailscale.io) Control Server. Available as [services.headscale](options.html#opt-services.headscale.enable)
>  
> +- [create_ap](https://github.com/lakinduakash/linux-wifi-hotspot), an module for creating wifi hotspots using the program linux-wifi-hotspot. Available as [services.create_ap](options.html#opt-services.create_ap.enable).

```suggestion
- [create_ap](https://github.com/lakinduakash/linux-wifi-hotspot), a module for creating wifi hotspots using the program linux-wifi-hotspot. Available as [services.create_ap](options.html#opt-services.create_ap.enable).
```
