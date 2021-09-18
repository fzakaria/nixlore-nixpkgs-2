From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorestic: init at 1.2.0
Date: Sat, 18 Sep 2021 03:03:00 +0000
Message-ID: <138350.rc711430924@nixpkgs.nixlore.dev>
In-Reply-To: <138350.patch.5cd2a1c1995f@nixpkgs.nixlore.dev>
References: <138350@nixpkgs.nixlore.dev> <138350.patch.5cd2a1c1995f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138350#discussion_r711430924
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9182,6 +9182,12 @@
>      githubId = 546296;
>      name = "Eric Ren";
>    };
> +  renesat = {

this should be in a separate commit: `maintainers: add renesat`
