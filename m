From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/using: convert to markdown
Date: Sat, 24 Apr 2021 01:06:09 +0000
Message-ID: <120319.rc619558340@nixpkgs.nixlore.dev>
In-Reply-To: <120319.patch.c30fe2412047@nixpkgs.nixlore.dev>
References: <120319@nixpkgs.nixlore.dev> <120319.patch.c30fe2412047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120319#discussion_r619558340
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -0,0 +1,356 @@
> [...]
> +
> +## Installing broken packages {#sec-allow-broken}
> +
> +There are two ways to try compiling a package which has been marked as broken.
> +
> +-   For allowing the build of a broken package once, you can use an environment variable for a single invocation of the nix tools:
> +
> +    ```shellSession

```suggestion
    ```ShellSession
```
