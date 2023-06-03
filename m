From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount-mode: init at 2023-02-04
Date: Sat, 03 Jun 2023 23:34:09 +0000
Message-ID: <228942.rc1215936141@nixpkgs.nixlore.dev>
In-Reply-To: <228942.patch.e66ff4e6a836@nixpkgs.nixlore.dev>
References: <228942@nixpkgs.nixlore.dev> <228942.patch.e66ff4e6a836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228942#discussion_r1215936141
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/beancount/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, melpaBuild
> +, fetchFromGitHub
> +, emacs
> +, writeText
> +,
> +}:

```suggestion
}:

```
