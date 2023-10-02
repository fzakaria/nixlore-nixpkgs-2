From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Mon, 02 Oct 2023 15:16:06 +0000
Message-ID: <254741.rc1342825276@nixpkgs.nixlore.dev>
In-Reply-To: <254741.rc1342771296@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.rc1342771296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1342825276
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/platform-support.chapter.md b/doc/using/platform-support.chapter.md
> @@ -0,0 +1,16 @@
> [...]
> +Below is a list of well-supported supported platforms, in terms of both CI resources and developer attention:
> +
> +- `x86_64-linux`: Highest level of support.
> +- `aarch64-linux`: Well supported, with most packages building successfully in CI.
> +- `aarch64-darwin`: Receives better support than `x86_64-darwin`.
> +- `x86_64-darwin`: Receives some support.
> +
> +Many other platforms are supported, with varying levels of support.

Thanks, I was looking for a way out of that one :D
