From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: rename from ipfs
Date: Fri, 26 Aug 2022 19:45:30 +0000
Message-ID: <183349.rc956395411@nixpkgs.nixlore.dev>
In-Reply-To: <183349.r1087455727@nixpkgs.nixlore.dev>
References: <183349@nixpkgs.nixlore.dev> <183349.r1087455727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183349#discussion_r956395411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -121,6 +121,8 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  - PHP 7.4 is no longer supported due to upstream not supporting this
>    version for the entire lifecycle of the 22.11 release.
>  
> +- The ipfs package and module were renamed to kubo.
> +

I don't think that is note worthy if we add an alias.
