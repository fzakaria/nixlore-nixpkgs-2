From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undocker: init at 1.0.3
Date: Thu, 01 Dec 2022 00:29:30 +0000
Message-ID: <202205.rc1036578536@nixpkgs.nixlore.dev>
In-Reply-To: <202205.rc1036562156@nixpkgs.nixlore.dev>
References: <202205@nixpkgs.nixlore.dev> <202205.rc1036562156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202205#discussion_r1036578536
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/undocker/default.nix b/pkgs/tools/misc/undocker/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, buildGoModule
> +, fetchFromSourcehut
> +,

fixed.
