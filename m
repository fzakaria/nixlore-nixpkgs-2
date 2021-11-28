From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: 462 -> 463
Date: Sun, 28 Nov 2021 02:56:55 +0000
Message-ID: <147399.rc757835646@nixpkgs.nixlore.dev>
In-Reply-To: <147399.patch.0fff6b89eac2@nixpkgs.nixlore.dev>
References: <147399@nixpkgs.nixlore.dev> <147399.patch.0fff6b89eac2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147399#discussion_r757835646
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -2022,6 +2022,16 @@ Superuser created successfully.
> [...]
> +      <listitem>
> +        <para>
> +          hydrus has been upgraded from version <literal>438</literal>
> +          to <literal>463</literal>. Since upgrading between releases
> +          this old is adviced against, be sure to have a backup of your
> +          data before upgrading . For details see
> +          <link xlink:href="https://hydrusnetwork.github.io/hydrus/help/getting_started_installing.html#big_updates">the
> +          hydrus manual</link>

```suggestion
          data before upgrading. For details, see
          <link xlink:href="https://hydrusnetwork.github.io/hydrus/help/getting_started_installing.html#big_updates">the
          hydrus manual</link>.
```
