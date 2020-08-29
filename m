From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc -> Languages & Frameworks -> Rust: Update
Date: Sat, 29 Aug 2020 16:03:11 +0000
Message-ID: <95165.rc479663539@nixpkgs.nixlore.dev>
In-Reply-To: <95165.patch.cd2dab91d69a@nixpkgs.nixlore.dev>
References: <95165@nixpkgs.nixlore.dev> <95165.patch.cd2dab91d69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95165#discussion_r479663539
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -477,7 +485,34 @@ in the `~/.config/nixpkgs/overlays` directory.
>      $ mkdir -p ~/.config/nixpkgs/overlays
>      $ ln -s $(pwd)/nixpkgs-mozilla/rust-overlay.nix ~/.config/nixpkgs/overlays/rust-overlay.nix
>  
> -The latest version can be installed with the following command:
> +### Declarative rust overlay installation

```suggestion
#### Declarative rust overlay installation
```
