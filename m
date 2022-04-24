From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: 0.96.10 -> 0.97.0
Date: Sun, 24 Apr 2022 00:26:04 +0000
Message-ID: <168169.rc857048123@nixpkgs.nixlore.dev>
In-Reply-To: <168169.r951136516@nixpkgs.nixlore.dev>
References: <168169@nixpkgs.nixlore.dev> <168169.r951136516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168169#discussion_r857048123
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -1922,6 +1922,12 @@
>            generating host-global NNCP configuration.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The <link xlink:href="https://musikcube.com">musikcube</link>

We don't need to list every minor package update between versions in release notes. Please drop this.
