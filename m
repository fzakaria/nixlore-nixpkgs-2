From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Migrated QT doc section to commonmark
Date: Thu, 26 Nov 2020 11:33:23 +0000
Message-ID: <105004.rc530965673@nixpkgs.nixlore.dev>
In-Reply-To: <105004.rc530921129@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev> <105004.rc530921129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004#discussion_r530965673
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
> @@ -0,0 +1,113 @@
> [...]
> +
> +```nix
> +mkDerivationWith myDeriver {
> +  # ...
> +}
> +```
> +
> +> If you cannot use `mkDerivationWith`, please refer to Locating runtime dependencies below.

Have made the changes. thanks :)
