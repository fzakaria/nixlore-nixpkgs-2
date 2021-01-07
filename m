From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashup-events: init at it's-complicated
Date: Thu, 07 Jan 2021 20:15:31 +0000
Message-ID: <107182.rc553564574@nixpkgs.nixlore.dev>
In-Reply-To: <107182.rc553554429@nixpkgs.nixlore.dev>
References: <107182@nixpkgs.nixlore.dev> <107182.rc553554429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107182#discussion_r553564574
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bashup-events/generic.nix b/pkgs/development/libraries/bashup-events/generic.nix
> @@ -0,0 +1,91 @@
> +{
> +  # general
> +  stdenv

I did this (i.e, this is how it was before the reformat commit), but nixpkgs-fmt disagrees.
