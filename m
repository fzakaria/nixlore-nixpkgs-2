From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbomnix: init at 1.4.5
Date: Mon, 17 Apr 2023 13:54:09 +0000
Message-ID: <224993.rc1168738116@nixpkgs.nixlore.dev>
In-Reply-To: <224993.rc1168473039@nixpkgs.nixlore.dev>
References: <224993@nixpkgs.nixlore.dev> <224993.rc1168473039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224993#discussion_r1168738116
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, curl
> +, gnugrep
> +, gnused
> +, gzip
> +, graphviz
> +, nix
> +, reuse
> +}:

Fixed in 0f1b2e7747bb9dea653ca76d107028bc25450b22, I hope I got your suggestion right.
