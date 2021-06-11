From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/functions/generators: convert to CommonMark
Date: Fri, 11 Jun 2021 13:08:21 +0000
Message-ID: <126004.rc649963569@nixpkgs.nixlore.dev>
In-Reply-To: <126004.rc648188998@nixpkgs.nixlore.dev>
References: <126004@nixpkgs.nixlore.dev> <126004.rc648188998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126004#discussion_r649963569
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/functions/generators.section.md b/doc/functions/generators.section.md
> @@ -0,0 +1,56 @@
> [...]
> +    merge = "diff3";
> +  };
> +}
> +```
> +
> +This will produce the following INI file as nix string:
> +
> +```

Thanks, fixed!
