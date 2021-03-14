From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/*: add missing languages to code fences
Date: Sun, 14 Mar 2021 01:24:41 +0000
Message-ID: <116257.rc593824503@nixpkgs.nixlore.dev>
In-Reply-To: <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
References: <116257@nixpkgs.nixlore.dev> <116257.patch.2c143a461438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116257#discussion_r593824503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -89,7 +89,7 @@ Type "help", "copyright", "credits" or "license" for more information.
>  Note that no other modules are in scope, even if they were imperatively
>  installed into our user environment as a dependency of a Python application:
>  
> -```
> +```python

Maybe `Python console`? https://github.com/github/linguist/blob/1608215d478162d1e4fb732db230ab61117a3a38/lib/linguist/languages.yml#L4459
