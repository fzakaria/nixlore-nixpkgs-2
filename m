From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc -> Languages & Frameworks -> Rust: Update
Date: Sat, 29 Aug 2020 23:57:35 +0000
Message-ID: <95165.rc479702156@nixpkgs.nixlore.dev>
In-Reply-To: <95165.patch.cd2dab91d69a@nixpkgs.nixlore.dev>
References: <95165@nixpkgs.nixlore.dev> <95165.patch.cd2dab91d69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95165#discussion_r479702156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -16,8 +16,9 @@ cargo
> [...]
>  scope with `nix-shell -p rustc cargo`.
>  
> -For daily builds (beta and nightly) use either rustup from
> -nixpkgs or use the [Rust nightlies
> +For other versions such as daily builds (beta and nightly),
> +use either `rustup` from nixpkgs (which will manage the rust installation in your home directory),
> +or use Mozilla's [Rust nightlies
>  overlay](#using-the-rust-nightlies-overlay).

```suggestion
or use Mozilla's [Rust nightlies overlay](#using-the-rust-nightlies-overlay).
```
