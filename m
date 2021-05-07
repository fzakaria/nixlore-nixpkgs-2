From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Fri, 07 May 2021 21:32:34 +0000
Message-ID: <122107.rc628544141@nixpkgs.nixlore.dev>
In-Reply-To: <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628544141
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -27,7 +27,7 @@
>      <para>The default Linux kernel was updated to the 5.10 LTS series, coming from the 5.4 LTS series.</para>
>     </listitem>
>     <listitem>
> -    <para>GNOME desktop environment was upgraded to 40, see the release notes for <link xlink:href="https://help.gnome.org/misc/release-notes/40.0/">40.0</link> and <link xlink:href="https://help.gnome.org/misc/release-notes/3.38/">3.38</link>.</para>
> +    <para>GNOME desktop environment was upgraded to 40, see the release notes for <link xlink:href="https://help.gnome.org/misc/release-notes/40.0/">40.0</link> and <link xlink:href="https://help.gnome.org/misc/release-notes/3.38/">3.38</link>. The `gnome3` attribute set has been renamed to `gnome` and so have been the NixOS options.</para>

Also mentioned the rename in the current RN.
