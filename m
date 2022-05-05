From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2022-04-11 -> 2022-05-02
Date: Thu, 05 May 2022 05:32:36 +0000
Message-ID: <171464.rc865564615@nixpkgs.nixlore.dev>
In-Reply-To: <171464.patch.d9609b37fc65@nixpkgs.nixlore.dev>
References: <171464@nixpkgs.nixlore.dev> <171464.patch.d9609b37fc65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171464#discussion_r865564615
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -11,14 +11,14 @@
> [...]
>    pname = "rust-analyzer-unwrapped";
> -  version = "2022-04-11";
> -  cargoSha256 = "sha256-pc8S+5g67vN9170ABiHGe1t4Go0F63UiOeLd71USYCI=";
> +  version = "2022-05-02";
> +  cargoSha256 = "sha256-uZCUruIBTNTKYWYb8xQgJ6FsKlRi+Sh5n7m7aVk+hHQ=";
>  
>    src = fetchFromGitHub {
>      owner = "rust-analyzer";

Should this also be updated?
