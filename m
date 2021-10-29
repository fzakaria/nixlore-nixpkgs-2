From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Fri, 29 Oct 2021 19:24:17 +0000
Message-ID: <141288.rc739482000@nixpkgs.nixlore.dev>
In-Reply-To: <141288.rc730271416@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.rc730271416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r739482000
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -930,33 +921,4 @@ Note that this will fetch the latest overlay version when rebuilding your system
>  
>  ### Rust overlay usage {#rust-overlay-usage}
>  
> -The overlay contains attribute sets corresponding to different versions of the rust toolchain, such as:

@happysalada I fleshed out how to use Oxalica's overlay from a `shell.nix`. Let me know if this is what you were thinking of!
