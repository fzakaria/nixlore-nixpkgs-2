From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/*: add missing languages to code fences
Date: Fri, 19 Mar 2021 18:57:26 +0000
Message-ID: <116257.rc597910231@nixpkgs.nixlore.dev>
In-Reply-To: <116257.rc597909240@nixpkgs.nixlore.dev>
References: <116257@nixpkgs.nixlore.dev> <116257.rc597909240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116257#discussion_r597910231
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -127,7 +129,7 @@ where they are known to differ. But there are ways to customize the argument:
>     }
>     ```
>     will result in:
> -   ```shell
> +   ```ShellSesssion

Have you tried building the manual to see if it renders these correctly? I've not seen this sort of meta language before.
