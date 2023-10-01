From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 09:50:54 +0000
Message-ID: <255688.rc1342109133@nixpkgs.nixlore.dev>
In-Reply-To: <255688.rc1342108826@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.rc1342108826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342109133
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, makeWrapper
> +, pciutils

That's a question for you to answer, not me.
