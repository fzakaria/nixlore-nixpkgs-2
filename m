From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicati: Add dataDir to service
Date: Sat, 25 Dec 2021 00:37:56 +0000
Message-ID: <152043.rc775092814@nixpkgs.nixlore.dev>
In-Reply-To: <152043.patch.c7008f8fdf49@nixpkgs.nixlore.dev>
References: <152043@nixpkgs.nixlore.dev> <152043.patch.c7008f8fdf49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152043#discussion_r775092814
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -190,6 +190,13 @@
>            usage in non-X11 environments, e.g. Wayland.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The option <literal>services.duplicati.dataDir</literal>
> +          option has been added to allow changing the location of

```suggestion
          has been added to allow changing the location of
```
