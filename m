From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: rename from ipfs
Date: Sun, 21 Aug 2022 01:18:58 +0000
Message-ID: <183349.rc950768007@nixpkgs.nixlore.dev>
In-Reply-To: <183349@nixpkgs.nixlore.dev>
References: <183349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183349#discussion_r950768007
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -343,6 +343,11 @@
>            this version for the entire lifecycle of the 22.11 release.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The ipfs package and module were renamed to kubo.
> +        </para>
> +      </listitem>

And documented, will attempt a build to check
