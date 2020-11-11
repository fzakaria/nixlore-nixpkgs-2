From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Document conventions around adding new maintainers
Date: Wed, 11 Nov 2020 12:42:53 +0000
Message-ID: <96666.rc521331642@nixpkgs.nixlore.dev>
In-Reply-To: <96666.rc521307460@nixpkgs.nixlore.dev>
References: <96666@nixpkgs.nixlore.dev> <96666.rc521307460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96666#discussion_r521331642
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.xml b/doc/stdenv/meta.xml
> @@ -190,7 +190,7 @@ hello-2.3  A program that produces a familiar, friendly greeting
>      <listitem>
>       <para>
>        A list of names and e-mail addresses of the maintainers of this Nix expression. If you would like to be a maintainer of a package, you may want to add yourself to <link

While I agree this sentence can probably be improved further, I'm reluctant to delay this PR even more by increasing its scope.

It is probably good to keep the information that it is OK to add yourself as a maintainer - that seems lost in your proposal.
