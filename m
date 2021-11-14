From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins: Add tabline-nvim and luatab-nvim
Date: Sun, 14 Nov 2021 12:38:33 +0000
Message-ID: <145606.rc748848652@nixpkgs.nixlore.dev>
In-Reply-To: <145606.rc748663968@nixpkgs.nixlore.dev>
References: <145606@nixpkgs.nixlore.dev> <145606.rc748663968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145606#discussion_r748848652
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5030,7 +5030,7 @@
>      }];
>    };
>    ivankovnatsky = {
> -    email = "ikovnatsky@protonmail.ch";
> +    email = "75213+ivankovnatsky@users.noreply.github.com";

email is required (see comment at top of maintainer-list.nix). If you are not active, you can also remove yourself from the list (though I hope it wont be necessary).
