From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scanservjs: init at 2.27.1; nixos/scanservjs: init
Date: Wed, 04 Dec 2024 17:20:47 +0000
Message-ID: <249806.rc1869979835@nixpkgs.nixlore.dev>
In-Reply-To: <249806@nixpkgs.nixlore.dev>
References: <249806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249806#discussion_r1869979835
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -89,6 +89,8 @@
>  
>  - [Eintopf](https://eintopf.info), community event and calendar web application. Available as [services.eintopf](options.html#opt-services.eintopf).
>  
> +- [scanservjs](https://github.com/sbs20/scanservjs/), a web UI for SANE scanners. Available at [services.scanservjs](#opt-services.scanservjs.enable).

Should go to 25.05, unless we want to backport it
