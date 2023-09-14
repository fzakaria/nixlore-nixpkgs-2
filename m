From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Thu, 14 Sep 2023 13:54:05 +0000
Message-ID: <254741.rc1325991664@nixpkgs.nixlore.dev>
In-Reply-To: <254741.rc1323679237@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.rc1323679237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1325991664
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manual.md.in b/doc/manual.md.in
> @@ -13,3 +13,7 @@ builders.md
>  development.md
>  contributing.md
>  ```
> +
> +```{=include=} appendix
> +platform-support.appendix.md
> +```

Sounds good, I'll look for a place. I do think we need to make this section a little more discursive if it's not tucked in in an appendix. Don't worry, I'll leave the list in ;)
