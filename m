From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual/release_notes: add kernelParams notes
Date: Fri, 15 Oct 2021 23:32:45 +0000
Message-ID: <141818.rc730171726@nixpkgs.nixlore.dev>
In-Reply-To: <141818.rc730170116@nixpkgs.nixlore.dev>
References: <141818@nixpkgs.nixlore.dev> <141818.rc730170116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141818#discussion_r730171726
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -55,6 +55,11 @@
>            actions.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          KDE Plasma now finally works on Wayland.

I would guess that someone quick-merged changes with release notes, without checking md-to-db (#141820) --  here #100057
