From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/maintainers-list: add Matrix IDs
Date: Fri, 01 Oct 2021 22:00:53 +0000
Message-ID: <140136.rc720561876@nixpkgs.nixlore.dev>
In-Reply-To: <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
References: <140136@nixpkgs.nixlore.dev> <140136.patch.f887d5b363b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140136#discussion_r720561876
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4777,6 +4860,7 @@
>    };
>    irenes = {
>      name = "Irene Knapp";
> +    matrix = "@irene:matrix.org";

This is incorrect. It's @irenes:matrix.org.
