From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Thu, 07 Jan 2021 19:54:34 +0000
Message-ID: <91944.rc553554394@nixpkgs.nixlore.dev>
In-Reply-To: <91944.patch.91e580397ee2@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev> <91944.patch.91e580397ee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#discussion_r553554394
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -215,6 +215,22 @@
>       which is the new stable release.  OpenAFS 1.6 was removed.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     MariaDB has been updated to 10.5.
> +     Before you upgrade, it would be best to take a backup of your databaseand read

```suggestion
     Before you upgrade, it would be best to take a backup of your database and read
```
