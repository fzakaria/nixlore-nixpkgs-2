From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add myself as a code owner of the contributing documentation
Date: Wed, 09 Aug 2023 18:21:32 +0000
Message-ID: <248166.rc1289016154@nixpkgs.nixlore.dev>
In-Reply-To: <248166.patch.0d4e8459aea2@nixpkgs.nixlore.dev>
References: <248166@nixpkgs.nixlore.dev> <248166.patch.0d4e8459aea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248166#discussion_r1289016154
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -58,9 +58,11 @@
> [...]
>  /maintainers/scripts/doc @jtojnar @ryantm
>  
> -/doc/build-aux/pandoc-filters @jtojnar
> -/doc/contributing/ @fricklerhandwerk
> -/doc/contributing/contributing-to-documentation.chapter.md @jtojnar @fricklerhandwerk
> +# Contributor documentation
> +/CONTRIBUTING.md @infinisil
> +/.github/PULL_REQUEST_TEMPLATE.md

Should this be `/.github/PULL_REQUEST_TEMPLATE.md @infinisil`?
