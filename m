From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 05 Jun 2022 10:25:17 +0000
Message-ID: <167249.rc889676298@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r889676298
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -562,6 +562,14 @@
> [...]
> +      <listitem>
> +        <para>
> +          <link xlink:href="https://github.com/benbusby/whoogle-search">whoogle-search</link>,
> +          a self-hosted, ad-free, privacy-respecting metasearch engine.
> +          Available as
> +          <link xlink:href="options.html#opt-services.whoogle-search.enable">services.whoogle-search</link>.
> +        </para>
> +      </listitem>

Should be in the 22.11 section.
