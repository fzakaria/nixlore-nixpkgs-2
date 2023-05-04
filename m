From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Codeowners errors
Date: Thu, 04 May 2023 21:04:18 +0000
Message-ID: <217312.rc1185513624@nixpkgs.nixlore.dev>
In-Reply-To: <217312.rc1181074245@nixpkgs.nixlore.dev>
References: <217312@nixpkgs.nixlore.dev> <217312.rc1181074245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217312#discussion_r1185513624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -66,22 +66,22 @@
> [...]
> +/nixos/doc/manual/development/meta-attributes.xml
> +/nixos/doc/manual/development/option-declarations.xml
> +/nixos/doc/manual/development/option-def.xml
> +/nixos/doc/manual/development/option-types.xml
> +/nixos/doc/manual/development/replace-modules.xml
> +/nixos/doc/manual/development/writing-modules.xml
> +/nixos/doc/manual/man-nixos-option.xml
> +/nixos/modules/installer/tools/nixos-option.sh

Technically they do not do anything, so we could.
