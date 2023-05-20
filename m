From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fix some typos
Date: Sat, 20 May 2023 02:27:54 +0000
Message-ID: <232923.rc1199532860@nixpkgs.nixlore.dev>
In-Reply-To: <232923.patch.701bcdbead75@nixpkgs.nixlore.dev>
References: <232923@nixpkgs.nixlore.dev> <232923.patch.701bcdbead75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232923#discussion_r1199532860
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -221,7 +221,7 @@ In addition to numerous new and upgraded packages, this release includes the fol
>  
>  - `mysql57` has been removed. Please update to `mysql80` or `mariadb`. See the [upgrade guide](https://mariadb.com/kb/en/upgrading-from-mysql-to-mariadb/) for more information.
>  
> -- Consequently, `cqrlog` and `amorok` now use `mariadb` instead of `mysql57` for their embedded databases. Running `mysql_upgrade` may be neccesary.
> +- Consequently, `cqrlog` and `amorok` now use `mariadb` instead of `mysql57` for their embedded databases. Running `mysql_upgrade` may be neccessary.

```suggestion
- Consequently, `cqrlog` and `amorok` now use `mariadb` instead of `mysql57` for their embedded databases. Running `mysql_upgrade` may be necessary.
```
