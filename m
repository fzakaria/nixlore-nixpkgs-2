From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 13:48:33 +0000
Message-ID: <97298.rc484934733@nixpkgs.nixlore.dev>
In-Reply-To: <97298.patch.70399cc1ce0e@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev> <97298.patch.70399cc1ce0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#discussion_r484934733
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2787,6 +2787,12 @@
>      githubId = 541748;
>      name = "Felipe Espinoza";
>    };
> +  felschr = {

This needs broken out into a separate commit. E.g. e6f4f3a388bfee6b1554e056834ba477f7704c59
