From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Wed, 13 Sep 2023 08:29:18 +0000
Message-ID: <254741.rc1324165448@nixpkgs.nixlore.dev>
In-Reply-To: <254741.rc1323672969@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.rc1323672969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1324165448
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/platform-support.appendix.md b/doc/platform-support.appendix.md
> @@ -0,0 +1,11 @@
> +# Platform Support {#appendix-platform-support}
> +
> +Currently, the `x86_64-linux` platform receives the highest level of support, both in terms of CI and of developer attention.
> +The `aarch64-linux` plaform is also well supported, with most packages building succesfully in CI.
> +
> +On Darwin, `aarch64-darwin` receives better support than `x86_64-darwin`.

Sometimes you do just want to scan through.

Could have the more verbose description and a more concise table showing support?
