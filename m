From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/wordpress: Fix loosing theme and plugin settings on update
Date: Tue, 30 Aug 2022 20:33:12 +0000
Message-ID: <188863.rc958904467@nixpkgs.nixlore.dev>
In-Reply-To: <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
References: <188863@nixpkgs.nixlore.dev> <188863.patch.58a4f0b116a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188863#discussion_r958904467
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -414,6 +414,18 @@
>            instead.
>          </para>
>        </listitem>
> +      <listitem>

still need to rebuild these xml release notes from the markdown.
