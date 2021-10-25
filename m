From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Mon, 25 Oct 2021 08:46:31 +0000
Message-ID: <142758.rc735385270@nixpkgs.nixlore.dev>
In-Reply-To: <142758.rc735173469@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev> <142758.rc735173469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735385270
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -357,6 +357,13 @@
>            <link linkend="opt-services.multipath.enable">services.multipath</link>.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <link xlink:href="https://github.com/hifi/heisenbridge">heisenbridge</link>,
> +          a bouncer-style Matrix IRC bridge. Available as
> +          <link linkend="opt-services.heisenbridge.enable">services.heisenbridge</link>.

Oh wow, this is awfully inconsistent ^^ especially since some also have `option.html` (singluar) for some reason.
