From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Tue, 11 Jul 2023 07:00:25 +0000
Message-ID: <242681.rc1259276314@nixpkgs.nixlore.dev>
In-Reply-To: <242681.r1523555082@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.r1523555082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1259276314
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15206,6 +15206,7 @@
>        fingerprint = "6CEB 4A2F E6DC C345 1B2B  4733 AD52 C5FB 3EFE CC7A";
>      }];
>    };
> +

This added newline seems unrelated, please remove it.

```suggestion
```
