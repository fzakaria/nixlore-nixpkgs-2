From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/*: add missing languages to code fences
Date: Mon, 15 Mar 2021 15:51:06 +0000
Message-ID: <116257.rc594457922@nixpkgs.nixlore.dev>
In-Reply-To: <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
References: <116257@nixpkgs.nixlore.dev> <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116257#discussion_r594457922
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -37,7 +37,7 @@ mkShell {
>  
>  This will produce a dotnet installation that has the dotnet 3.1, 3.0, and 2.1 sdk. The first sdk listed will have it's cli utility present in the resulting environment. Example info output:
>  
> -```
> +```shell

There is still a log of `ShellSesssion`s.
