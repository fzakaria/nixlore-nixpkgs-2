From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Mon, 10 Jan 2022 15:48:11 +0000
Message-ID: <144761.rc781311545@nixpkgs.nixlore.dev>
In-Reply-To: <144761.rc744116777@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.rc744116777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r781311545
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch b/pkgs/tools/virtualization/google-compute-guest-agent/0001-oslogin-add-disable-toggle-in-conf-file.patch
> @@ -0,0 +1,40 @@
> +From f318f525149b06365e9f0c7f642f09f401c3e1c1 Mon Sep 17 00:00:00 2001
> +From: =?UTF-8?q?F=C3=A9lix=20Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
> +Date: Fri, 5 Nov 2021 15:40:13 +0100
> +Subject: [PATCH] oslogin: add disable toggle in conf file

@NinjaTrappeur are you fine with me trying to upstream this patch?
