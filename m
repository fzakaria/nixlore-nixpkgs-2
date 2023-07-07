From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Fri, 07 Jul 2023 21:07:02 +0000
Message-ID: <241741.rc1256480779@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.277aa4934ea6@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.277aa4934ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1256480779
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/zig.section.md b/doc/languages-frameworks/zig.section.md
> @@ -0,0 +1,34 @@
> [...]
> +## Overview {#zig-overview}
> +
> +The Zig compiler and a builder function are available in Nixpkgs.
> +
> +## Zig program packages in Nixpkgs {#zig-program-packages-in-nixpkgs}
> +
> +Zig programs can be built using `buildZigPackage`. This builder function is available under any Zig compiler version.
> +The following example shows a Zig program. It uses Zig 0.9.

```suggestion
Zig programs can be built using `buildZigPackage`. This builder function is available under any Zig compiler version.

The following example shows a Zig program. It uses Zig 0.9.
```
