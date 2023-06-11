From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 4.10.1 -> 4.14.2
Date: Sun, 11 Jun 2023 20:55:50 +0000
Message-ID: <237039.rc1225923344@nixpkgs.nixlore.dev>
In-Reply-To: <237039.patch.d1aab88879f8@nixpkgs.nixlore.dev>
References: <237039@nixpkgs.nixlore.dev> <237039.patch.d1aab88879f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237039#discussion_r1225923344
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2222,6 +2222,13 @@
>      githubId = 68566724;
>      name = "bootstrap-prime";
>    };
> +  boozedog = {
> +    name = "David A. Buser (boozedog)";

```suggestion
    name = "David A. Buser";
```
