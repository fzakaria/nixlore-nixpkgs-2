From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Wed, 21 Jun 2023 08:37:00 +0000
Message-ID: <237892.rc1236627277@nixpkgs.nixlore.dev>
In-Reply-To: <237892.rc1235807903@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev> <237892.rc1235807903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#discussion_r1236627277
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/default.nix b/pkgs/development/pharo/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    homepage = "https://pharo.org";
> +    longDescription = ''
> +      Pharo's goal is to deliver a clean, innovative, free open-source
> +      Smalltalk-inspired environment. By providing a stable and small core
> +      system, excellent dev tools, and maintained releases, Pharo is an
> +      attractive platform to build and deploy mission critical applications.
> +
> +      This package provides the executable VM. You should probably not care

Oops, no I don't think it's relevant, I just copy-pasted the description from the previous version of this package. I'll remove this.
