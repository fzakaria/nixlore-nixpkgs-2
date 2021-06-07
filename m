From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Parse as CommonMark
Date: Mon, 07 Jun 2021 02:33:38 +0000
Message-ID: <125838.rc646235801@nixpkgs.nixlore.dev>
In-Reply-To: <125838.patch.3c78ad2561a8@nixpkgs.nixlore.dev>
References: <125838@nixpkgs.nixlore.dev> <125838.patch.3c78ad2561a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125838#discussion_r646235801
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/contributing-to-documentation.chapter.md b/doc/contributing/contributing-to-documentation.chapter.md
> @@ -22,3 +22,78 @@ $ nix-shell
>  ```
>  
>  If the build succeeds, the manual will be in `./result/share/doc/nixpkgs/manual.html`.
> +
> +## Syntax {#sec-contributing-markup}
> +
> +As per [RFC 0062](https://github.com/NixOS/rfcs/pull/72), all new documentation content should be written in [CommonMark](https://commonmark.org/) Markdown dialect.

```suggestion
As per [RFC 0072](https://github.com/NixOS/rfcs/pull/72), all new documentation content should be written in [CommonMark](https://commonmark.org/) Markdown dialect.
```
