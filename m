From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clairvoyance: 2.0.6 -> 2.5.3
Date: Fri, 01 Sep 2023 07:39:59 +0000
Message-ID: <252714.rc1312683755@nixpkgs.nixlore.dev>
In-Reply-To: <252714.rc1312667153@nixpkgs.nixlore.dev>
References: <252714@nixpkgs.nixlore.dev> <252714.rc1312667153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252714#discussion_r1312683755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/clairvoyance/default.nix b/pkgs/tools/security/clairvoyance/default.nix
> @@ -5,14 +5,14 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "clairvoyance";
> -  version = "2.0.6";
> +  version = "2.5.3";

Upp, it was wrong. Thanks.
