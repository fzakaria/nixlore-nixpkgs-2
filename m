From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers-list: add a GDPR note, avoid unnecessary data collection
Date: Fri, 17 Jul 2020 12:16:21 +0000
Message-ID: <93343.rc456404418@nixpkgs.nixlore.dev>
In-Reply-To: <93343.patch.f13283c3f545@nixpkgs.nixlore.dev>
References: <93343@nixpkgs.nixlore.dev> <93343.patch.f13283c3f545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93343#discussion_r456404418
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12,6 +12,7 @@
>          longkeyid = "rsa2048/0x0123456789ABCDEF";
>          fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
>        }];
> +      pronoun = "they/them";

```suggestion
      pronouns = "they/them";
```
