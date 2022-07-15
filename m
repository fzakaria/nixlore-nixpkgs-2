From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 15:44:36 +0000
Message-ID: <181596.rc922291253@nixpkgs.nixlore.dev>
In-Reply-To: <181596.patch.7d85a1821ee6@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.patch.7d85a1821ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922291253
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7857,6 +7857,12 @@
>      githubId = 26470037;
>      name = "Markus Kowalewski";
>    };
> +  mariaa144 = {

This should be in a separate commit.
