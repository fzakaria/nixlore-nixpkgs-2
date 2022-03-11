From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubemq: init kubemq-community at 2.2.12 and kubemqctl at 3.5.1
Date: Fri, 11 Mar 2022 11:02:20 +0000
Message-ID: <163657.rc824610258@nixpkgs.nixlore.dev>
In-Reply-To: <163657.patch.423913035a30@nixpkgs.nixlore.dev>
References: <163657@nixpkgs.nixlore.dev> <163657.patch.423913035a30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163657#discussion_r824610258
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14112,4 +14112,10 @@
>      github = "nigelgbanks";
>      githubId = 487373;
>    };
> +  brianmcgee = {

This should be a separate commit: `maintainers: add brianmcgee`

https://github.com/NixOS/nixpkgs/blob/a15fbdb88f38800c8e554772a12de8031815802a/maintainers/maintainer-list.nix#L49

Please sort the new entry alphabetically.
