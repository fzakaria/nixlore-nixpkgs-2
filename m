From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}clickshare-csc1: remove (qt4)
Date: Thu, 16 Jun 2022 19:38:59 +0000
Message-ID: <177913.rc899461972@nixpkgs.nixlore.dev>
In-Reply-To: <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
References: <177913@nixpkgs.nixlore.dev> <177913.patch.bd86db18330c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177913#discussion_r899461972
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -115,6 +115,20 @@
> [...]
> +        <para>
> +          The Barco ClickShare driver/client package
> +          <literal>pkgs.clickshare-csc1</literal> and its NixOS
> +          configuration option
> +          <literal>programs.clickshare-csc1.enable</literal> have been
> +          removed, as it requires <literal>qt4</literal>, which reached
> +          its end-of-life 2015 and will no longer be supported by
> +          nipxkgs.

"nixpkgs"
