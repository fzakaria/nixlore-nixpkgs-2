From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Thu, 25 Mar 2021 20:33:20 +0000
Message-ID: <117545.rc601819951@nixpkgs.nixlore.dev>
In-Reply-To: <117545.patch.19839492cc2c@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.patch.19839492cc2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r601819951
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1268,6 +1268,12 @@
>      githubId = 17880;
>      name = "Bodil Stokke";
>    };
> +  bootstrap-prime = {

Not that it bothers me that much, but usually we try to keep names in lexicographical order. Please move your entry further down the list.
