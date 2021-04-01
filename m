From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: Update doc to use CommonMark
Date: Thu, 01 Apr 2021 05:06:20 +0000
Message-ID: <108919.rc605377851@nixpkgs.nixlore.dev>
In-Reply-To: <108919.patch.a1e28d3740c9@nixpkgs.nixlore.dev>
References: <108919@nixpkgs.nixlore.dev> <108919.patch.a1e28d3740c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108919#discussion_r605377851
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/dlib.section.md b/doc/builders/packages/dlib.section.md
> @@ -0,0 +1,13 @@
> +# DLib
> +
> +[DLib](http://dlib.net/) is a modern, C++-based toolkit which provides several machine learning algorithms.
> +
> +## Compiling without AVX support

```suggestion
## Compiling without AVX support {#compiling-without-avx-support}
```
