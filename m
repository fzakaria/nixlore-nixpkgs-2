From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Sun, 15 Aug 2021 00:41:47 +0000
Message-ID: <133655.rc689009720@nixpkgs.nixlore.dev>
In-Reply-To: <133655.patch.10465d1e16fe@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.patch.10465d1e16fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689009720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -59,27 +59,37 @@
>      name = "Joachim Ernst";
>      github = "0x4A6F";
>      githubId = 9675338;
> -    keys = [{

Please revert the formatting changes.
