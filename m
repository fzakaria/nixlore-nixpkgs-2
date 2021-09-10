From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Fri, 10 Sep 2021 10:50:30 +0000
Message-ID: <137133.rc706086192@nixpkgs.nixlore.dev>
In-Reply-To: <137133.rc705736041@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.rc705736041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r706086192
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,89 @@
> +# SOURCE: https://github.com/NixOS/nixpkgs/pull/92787/files
> +
> +{ stdenv, lib, fetchFromGitHub, makeWrapper
> +

Yes please (also line 11)
