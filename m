From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Mon, 03 Apr 2023 23:58:55 +0000
Message-ID: <218545.rc1156563952@nixpkgs.nixlore.dev>
In-Reply-To: <218545.rc1156552846@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev> <218545.rc1156552846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#discussion_r1156563952
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -63,6 +63,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [v2rayA](https://v2raya.org), a Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel. Available as [services.v2raya](options.html#opt-services.v2raya.enable).
>  
> +- [wstunnel](https://github.com/erebe/wstunnel), a proxy tunnelling arbitrary TCP or UDP traffic through a WebSocket connection. Instances may be configured via [services.wstunnel](options.html#opt-services.wstunnel).

Changed the link to the new module-level enable option
