From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ivy: init at version 0.1.13
Date: Tue, 18 Jan 2022 21:45:36 +0000
Message-ID: <155524.rc787175965@nixpkgs.nixlore.dev>
In-Reply-To: <155524.patch.e963bf69be4a@nixpkgs.nixlore.dev>
References: <155524@nixpkgs.nixlore.dev> <155524.patch.e963bf69be4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155524#discussion_r787175965
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11116,6 +11116,12 @@
>        fingerprint = "4242 834C D401 86EF 8281  4093 86E3 0E5A 0F5F C59C";
>      }];
>    };
> +  smasher164 = {

This should be in a separate commit:
```
maintainers: add smasher164
ivy: init at 0.1.13
```
