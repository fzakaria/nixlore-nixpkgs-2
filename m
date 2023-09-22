From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Fri, 22 Sep 2023 09:18:06 +0000
Message-ID: <255854.rc1334124179@nixpkgs.nixlore.dev>
In-Reply-To: <255854.patch.9a7569ceb49e@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev> <255854.patch.9a7569ceb49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#discussion_r1334124179
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cntb/package.nix b/pkgs/by-name/cn/cntb/package.nix
> @@ -0,0 +1,31 @@
> +{ buildGoModule
> +, lib
> +, fetchFromGitHub
> +, stdenv

No longer used.
