From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sat, 18 Jun 2022 15:05:09 +0000
Message-ID: <177272.rc900957102@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc899348308@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc899348308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r900957102
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -164,6 +166,50 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +### `config` Options Reference
> +
> +The following attributes can be passed in [`config`](#chap-packageconfig).
> +
> +```{=docbook}
> +<include xmlns="http://www.w3.org/2001/XInclude" href="../doc-support/result/config-options.docbook.xml"/>
> +```
> +

Oops, my bad. Thanks for noticing
