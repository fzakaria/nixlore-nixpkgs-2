From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document conventions around adding new maintainers
Date: Wed, 11 Nov 2020 12:57:26 +0000
Message-ID: <96666.rc521339830@nixpkgs.nixlore.dev>
In-Reply-To: <96666.rc521307460@nixpkgs.nixlore.dev>
References: <96666@nixpkgs.nixlore.dev> <96666.rc521307460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96666#discussion_r521339830
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.xml b/doc/stdenv/meta.xml
> @@ -190,7 +190,7 @@ hello-2.3  A program that produces a familiar, friendly greeting
>      <listitem>
>       <para>
>        A list of names and e-mail addresses of the maintainers of this Nix expression. If you would like to be a maintainer of a package, you may want to add yourself to <link

I thought it was implied by "each new maintainer". However I guess we can be explicit that there is no barrier to becoming a new maintainer.

Ok, even if you don't want to update the previous sentence in this PR I still would like to clean up the modified sentence to be a bit more direct.
