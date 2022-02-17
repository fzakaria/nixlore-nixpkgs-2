From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Thu, 17 Feb 2022 20:33:35 +0000
Message-ID: <149689.rc809445238@nixpkgs.nixlore.dev>
In-Reply-To: <149689.rc767317605@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.rc767317605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r809445238
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -63,6 +63,10 @@ merging is handled.
>      ```
>      :::
>  
> +`types.type`
> +
> +:   The type of a type itself.

Good point, I extended the description!
