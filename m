From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 00:46:15 +0000
Message-ID: <175128.rc884350032@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884326766@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884326766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884350032
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     There are special keyboard layouts that are optimized to be ergonomic like
> +     [NEO](https://www.neo-layout.org/),
> +     [Dvorak](https://en.wikipedia.org/wiki/Dvorak_keyboard_layout) and
> +     [Colemak](https://colemak.com/), in opposition to the classic QWERTY layout
> +     which comes from typewriters and has not changed much since 1873.
> +     You might want to check them out.
> +     :::
> +

You are right. That information might not be useful and rather distracting here.

Should the mention of NEO in the existing documentation also be removed?
